CLASS lhc_attachments DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR Attachments RESULT result.

    METHODS updateDmsId FOR MODIFY
       keys FOR ACTION Attachments~updateDmsId RESULT result.

ENDCLASS.

CLASS lhc_attachments IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD updateDmsId.

    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<lfs_key>).

      " LOCAL MODE bypasses the UI lock to update Dmsid and wipe the HANA binary
      MODIFY ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
        ENTITY Attachments
        UPDATE FIELDS ( DmsId Content )
        WITH VALUE #( ( RequestId    = <lfs_key>-RequestId
                        AttachmentId = <lfs_key>-AttachmentId
                        DmsId        = <lfs_key>-%param-documentid
                        Content      = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
      ENTITY Attachments ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc_EmdRequest DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR EmdRequest RESULT result.

ENDCLASS.

CLASS lhc_EmdRequest IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_WorkflowInfo DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS setStepCount FOR DETERMINE ON MODIFY
       keys FOR WorkflowInfo~setStepCount.
    METHODS updateParentStatus FOR DETERMINE ON MODIFY
       keys FOR WorkflowInfo~updateParentStatus.

ENDCLASS.

CLASS lhc_WorkflowInfo IMPLEMENTATION.

  METHOD setStepCount.

    " Read keys of target workflow entities
    READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
      ENTITY WorkflowInfo
        FIELDS ( RequestId StepCount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_items).

    " Filter out records that already have a StepNumber assigned
    DELETE lt_wf_items WHERE StepCount IS NOT INITIAL.
    IF lt_wf_items IS INITIAL.
      RETURN.
    ENDIF.

    " Extract distinct parent RequestIds
    DATA(lt_parents) = lt_wf_items.
    SORT lt_parents BY RequestId.
    DELETE ADJACENT DUPLICATES FROM lt_parents COMPARING RequestId.

    IF lt_parents IS NOT INITIAL.

      SELECT db~request_id, MAX( db~step_count ) AS max_step
        FROM zrefx_emd_wf AS db
        INNER JOIN @lt_parents AS parents
          ON db~request_id = parents~RequestId
        GROUP BY db~request_id
        INTO TABLE @DATA(lt_max_steps).

      " Calculate and modify new step numbers
      DATA lt_update TYPE TABLE FOR UPDATE zrefx_i_emd_req\\WorkflowInfo.

      LOOP AT lt_parents INTO DATA(ls_parent).
        " Find existing max step for this parent
        READ TABLE lt_max_steps WITH KEY request_id = ls_parent-RequestId INTO DATA(ls_max).
        DATA(lv_current_step) = COND i( WHEN sy-subrc = 0 THEN ls_max-max_step ELSE 0 ).

        " Loop over new/unassigned entries for this parent and assign incremental numbers
        LOOP AT lt_wf_items ASSIGNING FIELD-SYMBOL(<fs_wf>) USING KEY entity WHERE RequestId = ls_parent-RequestId.
          lv_current_step += 1.

          " Format it as 2 digits zero-padded (e.g. '01', '02')
          DATA(lv_padded_step) = |{ lv_current_step WIDTH = 2 ALIGN = RIGHT PAD = '0' }|.

          APPEND VALUE #( %tky       = <fs_wf>-%tky
                          StepCount  = lv_padded_step ) TO lt_update.
        ENDLOOP.
      ENDLOOP.

      " Update memory with new step numbers
      IF lt_update IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
          ENTITY WorkflowInfo
            UPDATE FIELDS ( StepCount )
            WITH lt_update.
      ENDIF.
    ENDIF.

  ENDMETHOD.

  METHOD updateParentStatus.

    " 1. Read the newly created Workflow Info records from the RAP Buffer
    READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
      ENTITY WorkflowInfo
      FIELDS ( RequestId CurrentStatus DecisionOutcome ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_logs).

    DATA lt_parent_update TYPE TABLE FOR UPDATE zrefx_i_emd_req.

    " 2. Evaluate the SBPA payload and determine the new parent status
    LOOP AT lt_wf_logs INTO DATA(ls_wf_log).

      DATA lv_new_parent_status TYPE zrefx_de_status.
      CLEAR lv_new_parent_status.

      " Check if SBPA sent a final state (Rejection)
      IF ls_wf_log-CurrentStatus = 'REJECTED' OR ls_wf_log-CurrentStatus = 'REJECT'
         OR ls_wf_log-DecisionOutcome = 'REJECTED' OR ls_wf_log-DecisionOutcome = 'REJECT'.

        lv_new_parent_status = '04'. " Rejected Status

        " Check if SBPA sent a final state (Approval)
      ELSEIF ls_wf_log-CurrentStatus = 'COMPLETED' OR ls_wf_log-DecisionOutcome = 'COMPLETED'
             OR ls_wf_log-DecisionOutcome = 'APPROVED'.

        lv_new_parent_status = '03'. " Approved Status

      ENDIF.

      " Queue the parent for an update if a final state was reached
      IF lv_new_parent_status IS NOT INITIAL.
        APPEND VALUE #( %tky       = VALUE #( RequestId = ls_wf_log-RequestId )
                        Statuscode = lv_new_parent_status ) TO lt_parent_update.
      ENDIF.
    ENDLOOP.

    " 3. Remove duplicates (in case SBPA posted multiple logs simultaneously)
    IF lt_parent_update IS NOT INITIAL.
      SORT lt_parent_update BY %tky-RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_update COMPARING %tky-RequestId.
    ENDIF.

    " 4. Update the Parent EMD Request using LOCAL MODE
    IF lt_parent_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
        ENTITY EmdRequest
        UPDATE FIELDS ( Statuscode ) WITH lt_parent_update.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZREFX_I_EMD_REQ DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZREFX_I_EMD_REQ IMPLEMENTATION.

  METHOD adjust_numbers.

    " =====================================================================
    " 1. ROOT: Eminent Domain Request (EMDYYYYXXXX)
    " =====================================================================
    DATA lv_number_raw TYPE cl_numberrange_runtime=>nr_number. "value from number range

    LOOP AT mapped-emdrequest ASSIGNING FIELD-SYMBOL(<lfs_emd>).

      " Always check if the Request ID is already assigned
      IF <lfs_emd>-RequestId IS INITIAL.

        TRY.
            "-------------------------------------------------------------------------------*
            " Get Next number using Number range Object for Eminent Domain Process
            "-------------------------------------------------------------------------------*
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr       = '01'
                object            = 'ZREFX_EMNR'
              IMPORTING
                number            = lv_number_raw
            ).
          CATCH cx_number_ranges INTO DATA(lx_error).
            " Fail fast - if NR fails, the app cannot survive
            RAISE SHORTDUMP lx_error.
        ENDTRY.

        <lfs_emd>-RequestId = |{ CONV i( lv_number_raw ) }|.
        DATA(current_date) = cl_abap_context_info=>get_system_date( ).
        DATA(current_year) = current_date(4).

        " Prefix with EMD-YYYY-
        <lfs_emd>-RequestId  =  |{ 'EMD' }{ current_year }{ <lfs_emd>-RequestId }|.
        CONDENSE <lfs_emd>-RequestId NO-GAPS.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 2. CHILD: Request Attachments
    " =====================================================================
    LOOP AT mapped-attachments ASSIGNING FIELD-SYMBOL(<lfs_ratt>).

      IF <lfs_ratt>-AttachmentId IS INITIAL.

        TRY.
            DATA(lv_attachmentid) = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            " Handle exception: Skip processing if UUID generation fails
            CONTINUE.
        ENDTRY.

        " Fetch the temporary parent ID generated in Step 1
        DATA(lv_RequestId) = <lfs_ratt>-%tmp-RequestId.

        <lfs_ratt>-RequestId    = lv_RequestId.
        <lfs_ratt>-AttachmentId = lv_attachmentid.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 3. CHILD: Workflow Information (Logs)
    " =====================================================================
    LOOP AT mapped-workflowinfo ASSIGNING FIELD-SYMBOL(<lfs_wf>).

      IF <lfs_wf>-LogUuid IS INITIAL.

        TRY.
            <lfs_wf>-LogUuid = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Fetch the temporary parent ID generated in Step 1
        <lfs_wf>-RequestId = <lfs_wf>-%tmp-RequestId.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD save_modified.

    " =====================================================================
    " VARIABLE DECLARATIONS
    " =====================================================================
    " Variables for DMS Background Process
    DATA: lo_dms_op    TYPE REF TO zcl_refx_bgpf_emd_dms_up,
          lt_dms_queue TYPE zcl_refx_bgpf_emd_dms_up=>tt_context.

    " Variables for SBPA Background Process
    DATA: lo_sbpa_op TYPE REF TO zcl_refx_bgpf_emd_sbpa,
          lo_process TYPE REF TO if_bgmc_process_single_op,
          lx_bgmc    TYPE REF TO cx_bgmc.

    " Keep track of which Eminent Domain requests were officially 'Submitted'
    DATA lt_submitted_requests TYPE TABLE OF zrefx_emd_req-request_id.

    " =====================================================================
    " 1. TRACK SUBMISSIONS FROM 'CREATE'
    " =====================================================================
    IF create-emdrequest IS NOT INITIAL.
      LOOP AT create-emdrequest INTO DATA(ls_emd_create).
        IF ls_emd_create-Statuscode = '02'.
          APPEND ls_emd_create-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 2. TRACK SUBMISSIONS FROM 'UPDATE' (Draft to Submit Transition)
    " =====================================================================
    IF update-emdrequest IS NOT INITIAL.
      LOOP AT update-emdrequest INTO DATA(ls_emd_update).
        IF ls_emd_update-%control-Statuscode = if_abap_behv=>mk-on AND ls_emd_update-Statuscode = '02'.
          APPEND ls_emd_update-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 3. QUEUE MAIN REQUEST ATTACHMENTS (On Submission)
    " =====================================================================
    IF lt_submitted_requests IS NOT INITIAL.

      READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
        ENTITY EmdRequest BY \_Attachments
        FIELDS ( RequestId AttachmentId Filename Mimetype Content )
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_attachments_to_upload).

      LOOP AT lt_attachments_to_upload INTO DATA(ls_att).
        IF ls_att-Content IS NOT INITIAL.
          APPEND VALUE #( requestid    = ls_att-RequestId
                          attachmentid = ls_att-AttachmentId
                          content      = ls_att-Content
                          filename     = ls_att-Filename
                          mimetype     = ls_att-Mimetype
                        ) TO lt_dms_queue.
        ENDIF.
      ENDLOOP.

      " =====================================================================
      " 4. HANDLE SBPA WORKFLOW TRIGGER (For Submitted Requests)
      " =====================================================================
      READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
        ENTITY EmdRequest ALL FIELDS
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_full_requests).

      LOOP AT lt_full_requests INTO DATA(ls_full_req).
        TRY.
            lo_sbpa_op = NEW zcl_refx_bgpf_emd_sbpa( ).

            lo_sbpa_op->set_context_data(
              requestid   = CONV string( ls_full_req-RequestId )
              submittedby = CONV string( ls_full_req-InitiatorFullName )
            ).

            lo_process = cl_bgmc_process_factory=>get_default( )->create( ).
            lo_process->set_name( 'CallEmdSBPA' )->set_operation( lo_sbpa_op )->save_for_execution( ).

          CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
        ENDTRY.
      ENDLOOP.

    ENDIF.

    " =====================================================================
    " 5. QUEUE MAIN REQUEST ATTACHMENTS (For Direct API/UI Additions)
    " =====================================================================
    IF create-attachments IS NOT INITIAL.

      DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_emd_req.
      LOOP AT create-attachments ASSIGNING FIELD-SYMBOL(<ls_att_keys>).
        APPEND VALUE #( RequestId = <ls_att_keys>-RequestId ) TO lt_parent_keys.
      ENDLOOP.

      SORT lt_parent_keys BY RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING RequestId.

      READ ENTITIES OF zrefx_i_emd_req IN LOCAL MODE
        ENTITY EmdRequest FIELDS ( Statuscode )
        WITH lt_parent_keys RESULT DATA(lt_parents).

      LOOP AT create-attachments ASSIGNING FIELD-SYMBOL(<lfs_req_att>).
        IF <lfs_req_att>-Content IS INITIAL.
          CONTINUE.
        ENDIF.

        IF line_exists( lt_submitted_requests[ table_line = <lfs_req_att>-RequestId ] ).
          CONTINUE.
        ENDIF.

        READ TABLE lt_parents INTO DATA(ls_parent) WITH KEY entity COMPONENTS RequestId = <lfs_req_att>-RequestId.
        IF sy-subrc = 0 AND ( ls_parent-Statuscode = '01' OR ls_parent-Statuscode IS INITIAL ).
          CONTINUE.
        ENDIF.

        APPEND VALUE #( requestid    = <lfs_req_att>-RequestId
                        attachmentid = <lfs_req_att>-AttachmentId
                        content      = <lfs_req_att>-Content
                        filename     = <lfs_req_att>-Filename
                        mimetype     = <lfs_req_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 6. EXECUTE UNIFIED BGPF BACKGROUND UPLOAD
    " =====================================================================
    IF lt_dms_queue IS NOT INITIAL.
      TRY.
          lo_dms_op = NEW zcl_refx_bgpf_emd_dms_up( ).
          lo_dms_op->set_context_data( it_context = lt_dms_queue ).

          cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'EMD_Universal_DMS_Upload'
            )->set_operation( lo_dms_op
            )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDIF.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
