CLASS lhc_landclassattachment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateLcDmsId FOR MODIFY
       keys FOR ACTION LandClassAttachment~updateLcDmsId RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR LandClassAttachment RESULT result.

ENDCLASS.

CLASS lhc_landclassattachment IMPLEMENTATION.

  METHOD updateLcDmsId.
    DATA lv_empty_content TYPE xstring. " Used to wipe the HANA binary

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY LandClassAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId           = <ls_key>-RequestId
                        DigisignId          = <ls_key>-DigisignId
                        LandClassificationId = <ls_key>-LandClassificationId
                        LcAttachmentId      = <ls_key>-LcAttachmentId
                        Dmsid               = <ls_key>-%param-documentid
                        Content             = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY LandClassAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_digisignattachment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR DigiSignAttachment RESULT result.

    METHODS updateDigiDmsId FOR MODIFY
       keys FOR ACTION DigiSignAttachment~updateDigiDmsId RESULT result.



ENDCLASS.

CLASS lhc_digisignattachment IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD updateDigiDmsId.
    DATA lv_empty_content TYPE xstring. " Used to wipe the HANA binary

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY DigiSignAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId           = <ls_key>-RequestId
                        DigisignId          = <ls_key>-DigisignId
                        DigitalAttachmentId = <ls_key>-DigitalAttachmentId
                        Dmsid               = <ls_key>-%param-documentid
                        Content             = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY DigiSignAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).
  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZREFX_I_WF_ROW DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateParentStatus FOR DETERMINE ON MODIFY
       keys FOR ROWWorkflowInfo~updateParentStatus.
    METHODS calculateStepNumber FOR DETERMINE ON MODIFY
       keys FOR ROWWorkflowInfo~calculateStepNumber.
*    METHODS updateStepCount FOR DETERMINE ON MODIFY
*       keys FOR ROWWorkflowInfo~updateStepCount.

ENDCLASS.

CLASS lhc_ZREFX_I_WF_ROW IMPLEMENTATION.

  METHOD updateParentStatus.
    " 1. Read the newly created Workflow Info records from the RAP Buffer
    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY ROWWorkflowInfo
      FIELDS ( RequestId CurrentStatus DecisionOutcome ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_logs).

    DATA lt_parent_update TYPE TABLE FOR UPDATE zrefx_i_row_request.

    " 2. Evaluate the SBPA payload and determine the new parent status
    LOOP AT lt_wf_logs INTO DATA(ls_wf_log).

      DATA lv_new_parent_status TYPE string.
      CLEAR lv_new_parent_status.

      " Check if SBPA sent a final state (Rejection)
      IF ls_wf_log-CurrentStatus = 'REJECTED' OR ls_wf_log-CurrentStatus = 'REJECT'
         OR ls_wf_log-DecisionOutcome = 'REJECTED' OR ls_wf_log-DecisionOutcome = 'REJECT'.

        " Update this string to your exact ROW Rejection Status code (e.g., 'REJT' or '04')
        lv_new_parent_status = 'REJECTED'.
        lv_new_parent_status = '04'.
        " Check if SBPA sent a final state (Approval)
      ELSEIF ls_wf_log-CurrentStatus = 'COMPLETED' OR ls_wf_log-DecisionOutcome = 'COMPLETED'
             OR ls_wf_log-DecisionOutcome = 'APPROVED'.

        " Update this string to your exact ROW Approval Status code (e.g., 'APPR' or '03')
        lv_new_parent_status = '03'.

      ENDIF.

      " Queue the parent for an update if a final state was reached
      IF lv_new_parent_status IS NOT INITIAL.
        APPEND VALUE #( %tky       = VALUE #( RequestId = ls_wf_log-RequestId )
                        Statuscode = lv_new_parent_status ) TO lt_parent_update.
      ENDIF.
    ENDLOOP.

    " 3. Remove duplicates (in case SBPA posted multiple logs simultaneously for the same request)
    IF lt_parent_update IS NOT INITIAL.
      SORT lt_parent_update BY %tky-RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_update COMPARING %tky-RequestId.
    ENDIF.

    " 4. Update the Parent GL Request using LOCAL MODE (bypasses UI read-only locks)
    IF lt_parent_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY Row
        UPDATE FIELDS ( Statuscode ) WITH lt_parent_update.
    ENDIF.
  ENDMETHOD.



  METHOD calculateStepNumber.
    " 1. Read keys of target workflow entities
    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY ROWWorkflowInfo
        FIELDS ( RequestId StepCount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_items).

    " Filter out records that already have a StepNumber assigned
    DELETE lt_wf_items WHERE StepCount IS NOT INITIAL.
    IF lt_wf_items IS INITIAL.
      RETURN.
    ENDIF.

    " Extract distinct parent CompensationIds
    DATA(lt_parents) = lt_wf_items.
    SORT lt_parents BY RequestId.
    DELETE ADJACENT DUPLICATES FROM lt_parents COMPARING RequestId.

    IF lt_parents IS NOT INITIAL.

      SELECT db~request_id  , MAX( CAST( db~stepcount AS INT4 ) ) AS max_step " MAX( db~stepcount ) AS max_step
        FROM zrefx_wf_row AS db
        INNER JOIN @lt_parents AS parents
          ON db~request_id = parents~RequestId
        GROUP BY db~request_id
        INTO TABLE @DATA(lt_max_steps).

      " 3. Calculate and modify new step numbers
      DATA lt_update TYPE TABLE FOR UPDATE zrefx_i_row_request\\ROWWorkflowInfo.

      LOOP AT lt_parents INTO DATA(ls_parent).
        " Find existing max step for this parent
        READ TABLE lt_max_steps WITH KEY request_id = ls_parent-RequestId INTO DATA(ls_max).
        DATA(lv_current_step) = COND i( WHEN sy-subrc = 0 THEN ls_max-max_step ELSE 0 ).

        " Loop over new/unassigned entries for this parent and assign incremental numbers
        LOOP AT lt_wf_items ASSIGNING FIELD-SYMBOL(<fs_wf>) WHERE RequestId = ls_parent-RequestId.
          lv_current_step += 1.

          APPEND VALUE #( %tky       = <fs_wf>-%tky
                        StepCount    = lv_current_step ) TO lt_update.
        ENDLOOP.
      ENDLOOP.

      " 4. Update memory with new step numbers
      IF lt_update IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
          ENTITY ROWWorkflowInfo
            UPDATE FIELDS ( StepCount )
            WITH lt_update.
      ENDIF.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
CLASS lhc_sitevisitattachment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR SiteVisitAttachment RESULT result.

    METHODS updateSvDmsId FOR MODIFY
       keys FOR ACTION SiteVisitAttachment~updateSvDmsId RESULT result.

ENDCLASS.

CLASS lhc_sitevisitattachment IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD updateSvDmsId.

    DATA lv_empty_content TYPE xstring. " Used to wipe the HANA binary

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY SiteVisitAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId             = <ls_key>-RequestId
                        SiteId                = <ls_key>-SiteId
                        SiteVisitAttachmentId = <ls_key>-SiteVisitAttachmentId
                        Dmsid                 = <ls_key>-%param-documentid
                        Content               = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY SiteVisitAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc_attachments DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateDmsId FOR MODIFY
       keys FOR ACTION ReqAttachment~updateDmsId RESULT result.
    METHODS download FOR MODIFY
       keys FOR ACTION ReqAttachment~download RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR ReqAttachment RESULT result.

ENDCLASS.

CLASS lhc_attachments IMPLEMENTATION.

  METHOD updateDmsId.

    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      " LOCAL MODE bypasses the UI lock to update Dmsid and wipe the HANA binary
      MODIFY ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY ReqAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId         = <ls_key>-RequestId
                        AttachmentId      = <ls_key>-AttachmentId
                        Dmsid             = <ls_key>-%param-documentid
                        Content = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
      ENTITY ReqAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).


  ENDMETHOD.



  METHOD download.

    " Initialize the standard BTP CMIS Client
    DATA(lo_cmis_client) = cl_cmis_client_factory2=>get_instance( ).

    DATA: lv_repo_id    TYPE string,
          lv_documentid TYPE string.

    " Fetch the Repository ID from your newly built Config Table
*    SELECT SINGLE config_value
*      FROM zrefx_btp_config
*      WHERE object_id = 'repository_id'
*      INTO @lv_repo_id.

    lv_repo_id = zcl_refx_row_config=>get_instance( )->get_dms_repository_id( ).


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
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-reqattachment.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Document not found or already deleted in DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-reqattachment.

        CATCH cx_cmis_root INTO DATA(lx_cmis).
          " Network timeout or configuration failure
          APPEND VALUE #( %cid = <ls_key>-%cid
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-reqattachment.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Failed to download document from DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-reqattachment.
      ENDTRY.

    ENDLOOP.

  ENDMETHOD.
  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zrefx_i_row_request DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS cleanup_finalize REDEFINITION.
    METHODS adjust_numbers REDEFINITION.
    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zrefx_i_row_request IMPLEMENTATION.

  METHOD cleanup_finalize.
  ENDMETHOD.

  METHOD adjust_numbers.
*-------------------------------------------------------------------------------*
* Get Next number using Number range Object for ROW Process
*-------------------------------------------------------------------------------*
    DATA lv_number_raw TYPE cl_numberrange_runtime=>nr_number. "value from number range
    DATA lv_number TYPE string.
    " Variables to Trigger the SBPA for created complaints


    LOOP AT mapped-row ASSIGNING FIELD-SYMBOL(<fs_row>). "REFERENCE INTO DATA(map).
      IF <fs_row>-RequestId IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr       = '01'
                object            = 'ZREFX_RWNR'
*              quantity          = 1
              IMPORTING
                number            = lv_number_raw
            ).
          CATCH cx_number_ranges INTO DATA(lx_error)  ##NO_HANDLER.

        ENDTRY.
        lv_number = |{ CONV i( lv_number_raw ) }|.
        DATA(current_date) = cl_abap_context_info=>get_system_date( ).
        DATA(current_year) = current_date(4).
        lv_number  =  |{ 'ROW' } {  current_year } { lv_number  }|.
        CONDENSE  lv_number NO-GAPS.
        <fs_row>-RequestId = lv_number.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 2. CHILD: Request Attachments
    " =====================================================================
    LOOP AT mapped-reqattachment ASSIGNING FIELD-SYMBOL(<lfs_att>).
      TRY.
          DATA(lv_attachid) = cl_system_uuid=>create_uuid_c32_static( ).
        CATCH cx_uuid_error.
          " Handle exception: Add message to reported or skip
          CONTINUE.
      ENDTRY.

      DATA(lv_RequestId) = <lfs_att>-%tmp-RequestId.

      <lfs_att>-RequestId  = lv_RequestId.
      <lfs_att>-AttachmentId = lv_attachid.

    ENDLOOP.
    " =====================================================================
    " 3. CHILD: Workflow Instance
    " =====================================================================
    LOOP AT mapped-ROWWorkflowInfo ASSIGNING FIELD-SYMBOL(<ls_wf>).

      IF <ls_wf>-LogUuid IS INITIAL.

        TRY.
            <ls_wf>-LogUuid = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.

        <ls_wf>-RequestId = <ls_wf>-%tmp-RequestId.

      ENDIF.

    ENDLOOP.
    " =====================================================================
    " 4. CHILD: Site Visit
    " =====================================================================
    LOOP AT mapped-sitevisit ASSIGNING FIELD-SYMBOL(<ls_sv>).
      IF <ls_sv>-Id IS INITIAL.
        TRY.
            <ls_sv>-Id = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent request ID from the temporary buffer
        <ls_sv>-RequestId = <ls_sv>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 4.1. GRANDCHILD: Site Visit Attachments
    " =====================================================================
    LOOP AT mapped-sitevisitattachment ASSIGNING FIELD-SYMBOL(<ls_svatt>).
      IF <ls_svatt>-SiteVisitAttachmentId IS INITIAL.
        TRY.
            " Generating a C32 UUID as a placeholder since Dmsid is CHAR(255)
            <ls_svatt>-SiteVisitAttachmentId = cl_system_uuid=>create_uuid_c32_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent keys from the temporary buffer
        <ls_svatt>-SiteId    = <ls_svatt>-%tmp-SiteId.
        <ls_svatt>-RequestId = <ls_svatt>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 4.2. GRANDCHILD: Site Visit Nomination
    " =====================================================================
    LOOP AT mapped-sitevisitnom ASSIGNING FIELD-SYMBOL(<ls_svnom>).
      IF <ls_svnom>-NominationId IS INITIAL.
        TRY.
            <ls_svnom>-NominationId  = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent keys from the temporary buffer
        <ls_svnom>-Id         = <ls_svnom>-%tmp-Id.
        <ls_svnom>-RequestId = <ls_svnom>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 5. CHILD: DigiSignRoot
    " =====================================================================
    LOOP AT mapped-digisignroot ASSIGNING FIELD-SYMBOL(<lfs_ds_root>).
      IF <lfs_ds_root>-DigisignId IS INITIAL.
        TRY.
            <lfs_ds_root>-DigisignId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.
        <lfs_ds_root>-RequestId = <lfs_ds_root>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 5.1. GRANDCHILD: DigiSignAgency
    " =====================================================================
    LOOP AT mapped-digisignagency ASSIGNING FIELD-SYMBOL(<lfs_ds_agen>).
      IF <lfs_ds_agen>-AgencyId IS INITIAL.
        TRY.
            <lfs_ds_agen>-AgencyId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.
        <lfs_ds_agen>-DigisignId = <lfs_ds_agen>-%tmp-DigisignId.
        <lfs_ds_agen>-RequestId  = <lfs_ds_agen>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 5.2. GRANDCHILD: DigiSignAttachment
    " =====================================================================
    LOOP AT mapped-digisignattachment ASSIGNING FIELD-SYMBOL(<lfs_ds_att>).
      IF <lfs_ds_att>-DigitalAttachmentId IS INITIAL.
        TRY.
            <lfs_ds_att>-DigitalAttachmentId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.
        <lfs_ds_att>-DigisignId = <lfs_ds_att>-%tmp-DigisignId.
        <lfs_ds_att>-RequestId  = <lfs_ds_att>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.
    " =====================================================================
    " 5.3. GRANDCHILD: Land Classification
    " =====================================================================
    LOOP AT mapped-landclassification ASSIGNING FIELD-SYMBOL(<lfs_lc>).
      IF <lfs_lc>-LandClassificationId IS INITIAL.
        TRY.
            <lfs_lc>-LandClassificationId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.
        <lfs_lc>-DigisignId = <lfs_lc>-%tmp-DigisignId.
        <lfs_lc>-RequestId  = <lfs_lc>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.
    " =====================================================================
    " 5.4 GREAT-GRANDCHILD: Land Classification Attachment (UUID)
    " =====================================================================
    LOOP AT mapped-landclassattachment ASSIGNING FIELD-SYMBOL(<lfs_lc_att>).
      IF <lfs_lc_att>-LcAttachmentId IS INITIAL.
        TRY.
            <lfs_lc_att>-LcAttachmentId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.
        <lfs_lc_att>-DigisignId = <lfs_lc_att>-%tmp-DigisignId.
        <lfs_lc_att>-RequestId  = <lfs_lc_att>-%tmp-RequestId.
        <lfs_lc_att>-LandClassificationId = <lfs_lc_att>-%tmp-LandClassificationId.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD save_modified.

    " =====================================================================
    " VARIABLE DECLARATIONS
    " =====================================================================
    " Variables for DMS Background Process
    DATA: lo_dms_op    TYPE REF TO zcl_refx_bgpf_row_dms_up,
          lt_dms_queue TYPE zcl_refx_bgpf_row_dms_up=>tt_context.

    " Variables for SBPA Background Process
    DATA: lo_sbpa_op TYPE REF TO zcl_refx_bgpf_row_sbpa,
          lo_process TYPE REF TO if_bgmc_process_single_op,
          lx_bgmc    TYPE REF TO cx_bgmc.

    " Keep track of which Govt Land requests were officially 'Submitted' in this transaction
    DATA lt_submitted_requests TYPE TABLE OF zrefx_row-request_id.

    " =====================================================================
    " 1. TRACK SUBMISSIONS FROM 'CREATE'
    " =====================================================================
    IF create-row IS NOT INITIAL.
      LOOP AT create-row INTO DATA(ls_row_create).
        " If the UI immediately passed 'SUBM' on creation
        IF ls_row_create-Statuscode = '02'.
          APPEND ls_row_create-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 2. TRACK SUBMISSIONS FROM 'UPDATE' (Draft to Submit Transition)
    " =====================================================================
    IF update-row IS NOT INITIAL.
      LOOP AT update-row INTO DATA(ls_row_update).
        " Critical: Check if the UI *actually changed* the status to 'SUBM' during this update
        IF ls_row_update-%control-Statuscode = if_abap_behv=>mk-on AND
                                               ls_row_update-Statuscode = '02'.
          APPEND ls_row_update-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 3. QUEUE MAIN REQUEST ATTACHMENTS (On Submission)
    " =====================================================================
    " If any requests were officially submitted, we gather ALL their pending attachments
    IF lt_submitted_requests IS NOT INITIAL.

      READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY Row BY \_RequestAttachments
        FIELDS ( RequestId AttachmentId Filename Mimetype Content )
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_attachments_to_upload).

      LOOP AT lt_attachments_to_upload INTO DATA(ls_att).
        " Only trigger upload if there is physical file content in HANA
        IF ls_att-Content IS NOT INITIAL.
          APPEND VALUE #( entity_type  = 'REQ'
                          requestid    = ls_att-RequestId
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
      " Read the full Govt Land records that were just submitted
      READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY Row ALL FIELDS
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_full_requests).

      LOOP AT lt_full_requests INTO DATA(ls_full_req).
        TRY.
            lo_sbpa_op = NEW zcl_refx_bgpf_row_sbpa( ).

            " Set context for the workflow
            lo_sbpa_op->set_context_data(
              requestid   = ls_full_req-RequestId
              submittedby =  ls_full_req-Initiatorfullname
            ).

            " Queue the operation in bgPF
            lo_process = cl_bgmc_process_factory=>get_default( )->create( ).
            lo_process->set_name( 'CallROWSBPA' )->set_operation( lo_sbpa_op )->save_for_execution( ).

          CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
        ENDTRY.
      ENDLOOP.
    ENDIF.
    " =====================================================================
    " 5. QUEUE MAIN REQUEST ATTACHMENTS (For Direct API/UI Additions)
    " =====================================================================
    IF create-reqattachment IS NOT INITIAL.

      " 1. Read the parent status to ensure we don't upload Draft files
      DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_row_request.
      LOOP AT create-reqattachment ASSIGNING FIELD-SYMBOL(<ls_att_keys>).
        APPEND VALUE #( RequestId = <ls_att_keys>-RequestId ) TO lt_parent_keys.
      ENDLOOP.

      SORT lt_parent_keys BY RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING RequestId.

      READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
        ENTITY Row FIELDS ( Statuscode )
        WITH lt_parent_keys RESULT DATA(lt_parents).

      DATA lt_dms_create_api TYPE zcl_refx_bgpf_row_dms_up=>tt_context.

      LOOP AT create-reqattachment ASSIGNING FIELD-SYMBOL(<lfs_req_att>).
        " Skip if there's no content to upload
        IF <lfs_req_att>-Content IS INITIAL.
          CONTINUE.
        ENDIF.

        " === GUARD 1: DOUBLE TRIGGER PREVENTION ===
        " If this request was JUST submitted in this transaction,
        " the lt_submitted_requests block above already queued this file.
        IF line_exists( lt_submitted_requests[ table_line = <lfs_req_att>-RequestId ] ).
          CONTINUE.
        ENDIF.

        " === GUARD 2: DRAFT PREVENTION ===
        " If the parent is still a Draft, do not upload yet.
        READ TABLE lt_parents INTO DATA(ls_parent) WITH KEY entity COMPONENTS RequestId = <lfs_req_att>-RequestId.
        IF sy-subrc = 0 AND ( ls_parent-Statuscode = '01' OR ls_parent-Statuscode IS INITIAL ).
          CONTINUE.
        ENDIF.

        APPEND VALUE #( entity_type  = 'REQ'
                        requestid    = <lfs_req_att>-RequestId
                        attachmentid = <lfs_req_att>-AttachmentId
                        content      = <lfs_req_att>-Content
                        filename     = <lfs_req_att>-Filename
                        mimetype     = <lfs_req_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.

    ENDIF.

    " =====================================================================
    " 6. QUEUE SITE VISIT ATTACHMENTS (From SBPA Task/UI)
    " =====================================================================
    IF create-sitevisitattachment IS NOT INITIAL.
      LOOP AT create-sitevisitattachment ASSIGNING FIELD-SYMBOL(<lfs_sv_att>) WHERE Content IS NOT INITIAL.
        APPEND VALUE #( entity_type  = 'SV'
                        requestid    = <lfs_sv_att>-RequestId
                        siteid       = <lfs_sv_att>-SiteId
                        attachmentid = <lfs_sv_att>-SiteVisitAttachmentId
                        content      = <lfs_sv_att>-Content
                        filename     = <lfs_sv_att>-Filename
                        mimetype     = <lfs_sv_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 7. QUEUE DIGITAL SIGNATURE ATTACHMENTS (From SBPA Task/UI)
    " =====================================================================
    IF create-digisignattachment IS NOT INITIAL.
      LOOP AT create-digisignattachment ASSIGNING FIELD-SYMBOL(<lfs_digi_att>) WHERE Content IS NOT INITIAL.
        APPEND VALUE #( entity_type  = 'DIGI'
                        requestid    = <lfs_digi_att>-RequestId
                         digisignid  = <lfs_digi_att>-DigisignId
                        attachmentid = <lfs_digi_att>-DigitalAttachmentId
                        content      = <lfs_digi_att>-Content
                        filename     = <lfs_digi_att>-Filename
                        mimetype     = <lfs_digi_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 7.5 QUEUE LAND CLASSIFICATION ATTACHMENTS (SE_LAND = abap_true ONLY)
    " =====================================================================
    IF create-landclassattachment IS NOT INITIAL.

      " 1. Gather all parent keys to read the SE_LAND flag
      DATA lt_lc_keys TYPE TABLE FOR READ IMPORT zrefx_i_row_request\\LandClassification.

      LOOP AT create-landclassattachment ASSIGNING FIELD-SYMBOL(<ls_lc_att_keys>).
        APPEND VALUE #( RequestId            = <ls_lc_att_keys>-RequestId
                        DigisignId           = <ls_lc_att_keys>-DigisignId
                        LandClassificationId = <ls_lc_att_keys>-LandClassificationId ) TO lt_lc_keys.
      ENDLOOP.

      " Remove duplicates to minimize database reads
      SORT lt_lc_keys BY RequestId DigisignId LandClassificationId.
      DELETE ADJACENT DUPLICATES FROM lt_lc_keys COMPARING RequestId DigisignId LandClassificationId.

      " 2. Read the SeLand flag from the Parent Land Classification records
      IF lt_lc_keys IS NOT INITIAL.
        READ ENTITIES OF zrefx_i_row_request IN LOCAL MODE
          ENTITY LandClassification
          FIELDS ( SeLand )
          WITH lt_lc_keys
          RESULT DATA(lt_lc_parents).
      ENDIF.

      " 3. Loop through the attachments and queue ONLY if parent has SeLand = 'X'
      LOOP AT create-landclassattachment ASSIGNING FIELD-SYMBOL(<lfs_lc_att>) WHERE Content IS NOT INITIAL.

        " Find the corresponding parent record
        READ TABLE lt_lc_parents INTO DATA(ls_lc_parent)
             WITH KEY entity COMPONENTS RequestId            = <lfs_lc_att>-RequestId
                                        DigisignId           = <lfs_lc_att>-DigisignId
                                        LandClassificationId = <lfs_lc_att>-LandClassificationId.

        " Strictly check if SE_LAND is marked as true
        IF sy-subrc = 0 AND ls_lc_parent-SeLand = abap_true.

          APPEND VALUE #( entity_type          = 'LC'
                          requestid            = <lfs_lc_att>-RequestId
                          digisignid           = <lfs_lc_att>-DigisignId
                          landclassificationid = <lfs_lc_att>-LandClassificationId
                          attachmentid         = <lfs_lc_att>-LcAttachmentId
                          content              = <lfs_lc_att>-Content
                          filename             = <lfs_lc_att>-FileName
                          mimetype             = <lfs_lc_att>-MimeType ) TO lt_dms_queue.
        ENDIF.

      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 8. EXECUTE UNIFIED BGPF BACKGROUND UPLOAD
    " =====================================================================
    IF lt_dms_queue IS NOT INITIAL.
      TRY.
          lo_dms_op = NEW zcl_refx_bgpf_row_dms_up( ).
          lo_dms_op->set_context_data( it_context = lt_dms_queue ).

          cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'ROW_Universal_DMS_Upload'
            )->set_operation( lo_dms_op
            )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDIF.

  ENDMETHOD.
ENDCLASS.

CLASS lhc_ZREFX_I_ROW_REQUEST DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Row RESULT result.
    METHODS fetchrequesttypebeforesave FOR DETERMINE ON MODIFY
       keys FOR row~fetchrequesttypebeforesave.

ENDCLASS.

CLASS lhc_ZREFX_I_ROW_REQUEST IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD fetchRequestTypeBeforeSave.

  ENDMETHOD.

ENDCLASS.
