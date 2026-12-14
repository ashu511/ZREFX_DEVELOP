CLASS lhc_lndworkflowinfo DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateParentStatus FOR DETERMINE ON MODIFY
      keys FOR LNDWorkflowInfo~updateParentStatus.
    METHODS calculateStepNumber FOR DETERMINE ON MODIFY
      keys FOR LNDWorkflowInfo~calculateStepNumber.

ENDCLASS.

CLASS lhc_lndworkflowinfo IMPLEMENTATION.

  METHOD updateParentStatus.
    " 1. Read the newly created Workflow Info records from the RAP Buffer
    READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
      ENTITY LNDWorkflowInfo
      FIELDS ( LandAuditId CurrentStatus DecisionOutcome ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_logs).

    DATA lt_parent_update TYPE TABLE FOR UPDATE zrefx_i_landaudit.

    " 2. Evaluate the SBPA payload and determine the new parent status
    LOOP AT lt_wf_logs INTO DATA(ls_wf_log).

      DATA lv_new_parent_status TYPE string.
      CLEAR lv_new_parent_status.

      " Check if SBPA sent a final state (Rejection)
      IF ls_wf_log-CurrentStatus = 'REJECTED' OR ls_wf_log-CurrentStatus = 'REJECT'
         OR ls_wf_log-DecisionOutcome = 'REJECTED' OR ls_wf_log-DecisionOutcome = 'REJECT'.

        " Update this string to your exact ROW Rejection Status code (e.g., 'REJT' or '04')
        lv_new_parent_status = 'REJECTED'.
        lv_new_parent_status = '03'.
        " Check if SBPA sent a final state (Approval)
      ELSEIF ls_wf_log-CurrentStatus = 'COMPLETED' OR ls_wf_log-DecisionOutcome = 'COMPLETED'.
           "  OR ls_wf_log-DecisionOutcome = 'APPROVED'.

        " Update this string to your exact ROW Approval Status code (e.g., 'APPR' or '03')
        lv_new_parent_status = '04'.

      ENDIF.

      " Queue the parent for an update if a final state was reached
      IF lv_new_parent_status IS NOT INITIAL.
        APPEND VALUE #( %tky       = VALUE #( LandAuditId = ls_wf_log-LandAuditId )
                        Status = lv_new_parent_status
                        ApprovedDate = cl_abap_context_info=>get_system_date( )
                        Approver     = ls_wf_log-CurrentOwner
                        ) TO lt_parent_update.
      ENDIF.
    ENDLOOP.

    " 3. Remove duplicates (in case SBPA posted multiple logs simultaneously for the same request)
    IF lt_parent_update IS NOT INITIAL.
      SORT lt_parent_update BY %tky-LandAuditId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_update COMPARING %tky-LandAuditId.
    ENDIF.

    " 4. Update the Parent GL Request using LOCAL MODE (bypasses UI read-only locks)
    IF lt_parent_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
        ENTITY LandAudit
        UPDATE FIELDS ( Status ApprovedDate Approver ) WITH lt_parent_update.
    ENDIF.

  ENDMETHOD.

  METHOD calculateStepNumber.
      " 1. Read keys of target workflow entities
    READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
      ENTITY LNDWorkflowInfo
        FIELDS ( LandAuditId StepCount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_items).

    " Filter out records that already have a StepNumber assigned
    DELETE lt_wf_items WHERE StepCount IS NOT INITIAL.
    IF lt_wf_items IS INITIAL.
      RETURN.
    ENDIF.

    " Extract distinct parent CompensationIds
    DATA(lt_parents) = lt_wf_items.
    SORT lt_parents BY LandAuditId.
    DELETE ADJACENT DUPLICATES FROM lt_parents COMPARING LandAuditId.

    IF lt_parents IS NOT INITIAL.

      SELECT db~land_audit_id , MAX( CAST( db~stepcount AS INT4 ) ) AS max_step " MAX( db~stepcount ) AS max_step
        FROM zrefx_wf_lnd AS db
        INNER JOIN @lt_parents AS parents
          ON db~land_audit_id = parents~LandAuditId
        GROUP BY db~land_audit_id
        INTO TABLE @DATA(lt_max_steps).

      " 3. Calculate and modify new step numbers
      DATA lt_update TYPE TABLE FOR UPDATE zrefx_i_landaudit\\LNDWorkflowInfo.

      LOOP AT lt_parents INTO DATA(ls_parent).
        " Find existing max step for this parent
        READ TABLE lt_max_steps WITH KEY land_audit_id = ls_parent-LandAuditId INTO DATA(ls_max).
        DATA(lv_current_step) = COND i( WHEN sy-subrc = 0 THEN ls_max-max_step ELSE 0 ).

        " Loop over new/unassigned entries for this parent and assign incremental numbers
        LOOP AT lt_wf_items ASSIGNING FIELD-SYMBOL(<fs_wf>) WHERE LandAuditId = ls_parent-LandAuditId.
          lv_current_step += 1.

          APPEND VALUE #( %tky       = <fs_wf>-%tky
                        StepCount    = lv_current_step ) TO lt_update.
        ENDLOOP.
      ENDLOOP.

      " 4. Update memory with new step numbers
      IF lt_update IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
          ENTITY LNDWorkflowInfo
            UPDATE FIELDS ( StepCount )
            WITH lt_update.
      ENDIF.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_landattachment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateDmsId FOR MODIFY
       keys FOR ACTION LandAttachment~updateDmsId RESULT result.
    METHODS download FOR MODIFY
       keys FOR ACTION LandAttachment~download RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR LandAttachment RESULT result.

ENDCLASS.

CLASS lhc_landattachment IMPLEMENTATION.

  METHOD updateDmsId.
    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      " LOCAL MODE bypasses the UI lock to update Dmsid and wipe the HANA binary
      MODIFY ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
        ENTITY LandAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( LandAuditId       = <ls_key>-LandAuditId
                        AttachmentId      = <ls_key>-AttachmentId
                        Dmsid             = <ls_key>-%param-documentid
                        Content = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
      ENTITY LandAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

  METHOD download.
    DATA(lo_cmis_client) = cl_cmis_client_factory2=>get_instance( ).

    DATA: lv_repo_id    TYPE string,
          lv_documentid TYPE string.

    " Fetch the Repository ID from your newly built Config Table
*    SELECT SINGLE config_value
*      FROM zrefx_btp_config
*      WHERE object_id = 'repository_id'
*      INTO @lv_repo_id.
  lv_repo_id = zcl_refx_landaudit_config=>get_instance( )->get_dms_repository_id( ).

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).

      lv_documentid = <ls_key>-%param-documentid.

      " Skip if no document ID was provided by the UI5 payload
      IF lv_documentid IS INITIAL.
        CONTINUE.
      ENDIF.

      TRY.
          " 1. Attempt the download stream from BTP DMS
          CALL METHOD lo_cmis_client->get_content_stream
            EXPORTING
              iv_repository_id = lv_repo_id
              iv_object_id     = lv_documentid
            IMPORTING
              es_content       = DATA(lv_content).

          " 2. Pass the xstring (binary stream) back to the UI5 front-end
          APPEND VALUE #(
           %cid   = <ls_key>-%cid
           %param = VALUE #( content = lv_content-stream )
           ) TO result.

          " --- ERROR HANDLING ---
        CATCH cx_cmis_object_not_found.
          " Document might have been deleted directly in BTP
          APPEND VALUE #( %cid = <ls_key>-%cid
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-landattachment.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Document not found or already deleted in DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-landattachment.

        CATCH cx_cmis_root INTO DATA(lx_cmis).
          " Network timeout or configuration failure
          APPEND VALUE #( %cid = <ls_key>-%cid
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-landattachment.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Failed to download document from DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-landattachment.
      ENDTRY.

    ENDLOOP.

  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_LandAudit DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR LandAudit RESULT result.

ENDCLASS.

CLASS lhc_LandAudit IMPLEMENTATION.

  METHOD get_global_authorizations.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZREFX_I_LANDAUDIT DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZREFX_I_LANDAUDIT IMPLEMENTATION.

  METHOD adjust_numbers.
*-------------------------------------------------------------------------------*
* Get Next number using Number range Object for Land Audit Process
*-------------------------------------------------------------------------------*
    DATA lv_number_raw TYPE cl_numberrange_runtime=>nr_number. "value from number range
    DATA lv_number TYPE string.
    " Variables to Trigger the SBPA for created complaints


    LOOP AT mapped-landaudit ASSIGNING FIELD-SYMBOL(<fs_lnd>). "REFERENCE INTO DATA(map).
      IF <fs_lnd>-LandAuditId  IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr       = '01'
                object            = 'ZREFX_LDNR'
*              quantity          = 1
              IMPORTING
                number            = lv_number_raw
            ).
          CATCH cx_number_ranges INTO DATA(lx_error)  ##NO_HANDLER.

        ENDTRY.
        lv_number = |{ CONV i( lv_number_raw ) }|.
        DATA(current_date) = cl_abap_context_info=>get_system_date( ).
        DATA(current_year) = current_date(4).
        lv_number  =  |{ 'AUD' } {  current_year } { lv_number  }|.
        CONDENSE  lv_number NO-GAPS.
        <fs_lnd>-LandAuditId = lv_number.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 2. CHILD: Request Attachments
    " =====================================================================
    LOOP AT mapped-landattachment ASSIGNING FIELD-SYMBOL(<lfs_att>).
      TRY.
          DATA(lv_attachid) = cl_system_uuid=>create_uuid_c32_static( ).
        CATCH cx_uuid_error.
          " Handle exception: Add message to reported or skip
          CONTINUE.
      ENDTRY.

      DATA(lv_LandAuditId) = <lfs_att>-%tmp-LandAuditId.

      <lfs_att>-LandAuditId  = lv_LandAuditId.
      <lfs_att>-AttachmentId = lv_attachid.

    ENDLOOP.
    " =====================================================================
    " 3. CHILD: Workflow Instance
    " =====================================================================
    LOOP AT mapped-lndworkflowinfo ASSIGNING FIELD-SYMBOL(<ls_wf>).

      IF <ls_wf>-LogUuid IS INITIAL.

        TRY.
            <ls_wf>-LogUuid = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.

        <ls_wf>-LandAuditId = <ls_wf>-%tmp-LandAuditId.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 4. CHILD: Land
    " =====================================================================
    LOOP AT mapped-land ASSIGNING FIELD-SYMBOL(<ls_land>).

      IF <ls_land>-LandId IS INITIAL.

        TRY.
            <ls_land>-LandId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.

        <ls_land>-LandAuditId = <ls_land>-%tmp-LandAuditId.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD save_modified.

    " =====================================================================
    " VARIABLE DECLARATIONS
    " =====================================================================
    " Variables for DMS Background Process
    DATA: lo_dms_op    TYPE REF TO zcl_refx_bgpf_lnd_dms_up,
          lt_dms_queue TYPE zcl_refx_bgpf_lnd_dms_up=>tt_context.

    " Variables for SBPA Background Process
    DATA: lo_sbpa_op TYPE REF TO zcl_refx_bgpf_lnd_sbpa,
          lo_process TYPE REF TO if_bgmc_process_single_op,
          lx_bgmc    TYPE REF TO cx_bgmc.

    " Keep track of which Govt Land Audit requests were officially 'Submitted' in this transaction
    DATA lt_submitted_requests TYPE TABLE OF zrefx_land_audit-land_audit_id.

    " =====================================================================
    " 1. TRACK SUBMISSIONS FROM 'CREATE'
    " =====================================================================
    IF create-landaudit IS NOT INITIAL.
      LOOP AT create-landaudit INTO DATA(ls_lnd_create).
        " If the UI immediately passed 'SUBM' on creation
        APPEND ls_lnd_create-LandAuditId TO lt_submitted_requests.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 2. TRACK SUBMISSIONS FROM 'UPDATE' (Draft to Submit Transition)
    " =====================================================================
    IF update-landaudit IS NOT INITIAL.
      LOOP AT update-landaudit INTO DATA(ls_lnd_update).
        " Critical: Check if the UI *actually changed* the status to 'SUBM' during this update
        IF ls_lnd_update-%control-Status = if_abap_behv=>mk-on AND
                                               ls_lnd_update-Status = '02'.
          APPEND ls_lnd_update-LandAuditId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 3. QUEUE MAIN REQUEST ATTACHMENTS (On Submission)
    " =====================================================================
    " If any requests were officially submitted, we gather ALL their pending attachments
    IF lt_submitted_requests IS NOT INITIAL.

      READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
        ENTITY LandAudit BY \_Attachments
        FIELDS ( LandAuditId AttachmentId Filename Mimetype Content )
        WITH VALUE #( FOR req IN lt_submitted_requests ( LandAuditId = req ) )
        RESULT DATA(lt_attachments_to_upload).

      LOOP AT lt_attachments_to_upload INTO DATA(ls_att).
        " Only trigger upload if there is physical file content in HANA
        IF ls_att-Content IS NOT INITIAL.
          APPEND VALUE #( entity_type  = 'REQ'
                          requestid    = ls_att-LandAuditId
                          attachmentid = ls_att-AttachmentId
                          content      = ls_att-Content
                          filename     = ls_att-Filename
                          mimetype     = ls_att-Mimetype
                        ) TO lt_dms_queue.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 3. HANDLE SBPA WORKFLOW TRIGGER (For Submitted Requests)
    " =====================================================================
    " Read the full Govt Land records that were just submitted
    READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
      ENTITY LandAudit ALL FIELDS
      WITH VALUE #( FOR req IN lt_submitted_requests ( LandAuditId = req ) )
      RESULT DATA(lt_full_requests).

    LOOP AT lt_full_requests INTO DATA(ls_full_req).
      TRY.
          lo_sbpa_op = NEW zcl_refx_bgpf_lnd_sbpa( ).

          " Set context for the workflow
          lo_sbpa_op->set_context_data(
            requestid   = ls_full_req-LandAuditId

*            submittedby =  ls_full_req-
          ).

          " Queue the operation in bgPF
          lo_process = cl_bgmc_process_factory=>get_default( )->create( ).
          lo_process->set_name( 'CallROWSBPA' )->set_operation( lo_sbpa_op )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDLOOP.
    " =====================================================================
    " 5. QUEUE MAIN REQUEST ATTACHMENTS (For Direct API/UI Additions)
    " =====================================================================
    IF create-landattachment IS NOT INITIAL.

      " 1. Read the parent status to ensure we don't upload Draft files
      DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_landaudit.
      LOOP AT create-landattachment ASSIGNING FIELD-SYMBOL(<ls_att_keys>).
        APPEND VALUE #( LandAuditId = <ls_att_keys>-LandAuditId ) TO lt_parent_keys.
      ENDLOOP.

      SORT lt_parent_keys BY LandAuditId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING LandAuditId.

*      READ ENTITIES OF zrefx_i_landaudit IN LOCAL MODE
*        ENTITY LandAudit FIELDS ( Statuscode )
*        WITH lt_parent_keys RESULT DATA(lt_parents).

      DATA lt_dms_create_api TYPE zcl_refx_bgpf_lnd_dms_up=>tt_context.

      LOOP AT create-landattachment ASSIGNING FIELD-SYMBOL(<lfs_req_att>).
        " Skip if there's no content to upload
        IF <lfs_req_att>-Content IS INITIAL.
          CONTINUE.
        ENDIF.

        " === GUARD 1: DOUBLE TRIGGER PREVENTION ===
        " If this request was JUST submitted in this transaction,
        " the lt_submitted_requests block above already queued this file.
        IF line_exists( lt_submitted_requests[ table_line = <lfs_req_att>-LandAuditId ] ).
          CONTINUE.
        ENDIF.

        " === GUARD 2: DRAFT PREVENTION ===
*        " If the parent is still a Draft, do not upload yet.
*        READ TABLE lt_parents INTO DATA(ls_parent) WITH KEY entity COMPONENTS LandAuditId = <lfs_req_att>-LandAuditId.
*        IF sy-subrc = 0 AND ( ls_parent-Statuscode = '01' OR ls_parent-Statuscode IS INITIAL ).
*          CONTINUE.
*        ENDIF.

        APPEND VALUE #( entity_type  = 'REQ'
                        requestid    = <lfs_req_att>-LandAuditId
                        attachmentid = <lfs_req_att>-AttachmentId
                        content      = <lfs_req_att>-Content
                        filename     = <lfs_req_att>-Filename
                        mimetype     = <lfs_req_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.

    ENDIF.

    " =====================================================================
    " 8. EXECUTE UNIFIED BGPF BACKGROUND UPLOAD
    " =====================================================================
    IF lt_dms_queue IS NOT INITIAL.
      TRY.
          lo_dms_op = NEW zcl_refx_bgpf_lnd_dms_up( ).
          lo_dms_op->set_context_data( it_context = lt_dms_queue ).

          cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'LandAudit_DMS_Upload'
            )->set_operation( lo_dms_op
            )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDIF.
    " =====================================================================
    " 9. ECC INTEGRATION: Queue New Land Records via bgPF
    " =====================================================================
    IF create-land IS NOT INITIAL.
      DATA lt_ecc_queue TYPE zcl_refx_bgpf_lnd_ecc_up=>tt_land_audit.

      " Map the RAP Buffer directly to the SCM OData Structure
      LOOP AT create-land ASSIGNING FIELD-SYMBOL(<ls_land_create>).
        APPEND VALUE #(
        audit_id      = <ls_land_create>-LandAuditId
        land_no       = <ls_land_create>-Landno
        bukrs         = <ls_land_create>-Bukrs
        rebdbeno      = <ls_land_create>-Rebdbeno
*        audit_date    = <ls_land_create>-AuditDate
        requester     = <ls_land_create>-Requester
        approver      = <ls_land_create>-Approver
        status        = <ls_land_create>-Status
*        request_date  = <ls_land_create>-RequestDate
        approved_date = <ls_land_create>-ApprovedDate
        ) TO lt_ecc_queue.
      ENDLOOP.

      " Queue the Background Operation
      IF lt_ecc_queue IS NOT INITIAL.
        TRY.
            DATA(lo_ecc_op) = NEW zcl_refx_bgpf_lnd_ecc_up( ).
            lo_ecc_op->set_data( lt_ecc_queue ).

            cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'LandAudit_ECC_Upload'
            )->set_operation( lo_ecc_op
            )->save_for_execution( ).

          CATCH cx_bgmc INTO DATA(lx_ecc_bgmc) ##NO_HANDLER.
        ENDTRY.
      ENDIF.
    ENDIF.



  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
