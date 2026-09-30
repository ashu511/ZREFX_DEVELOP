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
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY DigiSignAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId           = <ls_key>-RequestId
                        DigisignId          = <ls_key>-DigisignId
                        DigitalAttachmentId = <ls_key>-DigitalAttachmentId
                        Dmsid               = <ls_key>-%param-documentid
                        Content             = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY DigiSignAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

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
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY SiteVisitAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId             = <ls_key>-RequestId
                        SiteId                = <ls_key>-SiteId
                        SiteVisitAttachmentId = <ls_key>-SiteVisitAttachmentId
                        Dmsid                 = <ls_key>-%param-documentid
                        Content               = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY SiteVisitAttachment ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc_workflowinstance DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateParentStatus FOR DETERMINE ON MODIFY
       keys FOR WorkflowInstance~updateParentStatus.
    METHODS setInitialDefaults FOR DETERMINE ON MODIFY
       keys FOR WorkflowInstance~setInitialDefaults.

ENDCLASS.

CLASS lhc_workflowinstance IMPLEMENTATION.

  METHOD updateParentStatus.

    " 1. Read the newly created Workflow Info records from the RAP Buffer
    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY WorkflowInstance
      FIELDS ( RequestId CurrentStatus DecisionOutcome ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_logs).

    DATA lt_parent_update TYPE TABLE FOR UPDATE zrefx_i_gl_request.

    " 2. Evaluate the SBPA payload and determine the new parent status
    LOOP AT lt_wf_logs INTO DATA(ls_wf_log).

      DATA lv_new_parent_status TYPE string.
      CLEAR lv_new_parent_status.

      " Check if SBPA sent a final state (Rejection)
      IF ls_wf_log-CurrentStatus = 'REJECTED' OR ls_wf_log-CurrentStatus = 'REJECT'
         OR ls_wf_log-DecisionOutcome = 'REJECTED' OR ls_wf_log-DecisionOutcome = 'REJECT'.

        " Update this string to your exact GL Rejection Status code (e.g., 'REJT' or '04')
        lv_new_parent_status = '04'.

        " Check if SBPA sent a final state (Approval)
      ELSEIF ls_wf_log-CurrentStatus = 'COMPLETED' OR ls_wf_log-DecisionOutcome = 'COMPLETED'
             OR ls_wf_log-DecisionOutcome = 'APPROVED'.

        " Update this string to your exact GL Approval Status code (e.g., 'APPR' or '03')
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
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY GovtLand
        UPDATE FIELDS ( Statuscode ) WITH lt_parent_update.
    ENDIF.

  ENDMETHOD.

  METHOD setInitialDefaults.

    DATA(lv_sys_date) = cl_abap_context_info=>get_system_date( ).
    DATA lt_wf_update TYPE TABLE FOR UPDATE zrefx_i_gl_request\\WorkflowInstance.

    " 1. Read newly created workflow instances
    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY WorkflowInstance
      FIELDS ( RequestId SubmissionDate StepCount ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_instances).

    IF lt_wf_instances IS INITIAL.
      RETURN.
    ENDIF.

    " 2. Extract unique Parent Request IDs
    DATA lt_parent_keys TYPE TABLE OF zrefx_gl-request_id.
    LOOP AT lt_wf_instances INTO DATA(ls_wf).
      APPEND ls_wf-RequestId TO lt_parent_keys.
    ENDLOOP.
    SORT lt_parent_keys.
    DELETE ADJACENT DUPLICATES FROM lt_parent_keys.

    " 3. Build a Range Table to safely allow GROUP BY in the SELECT statement
    DATA lr_request_ids TYPE RANGE OF zrefx_gl-request_id.
    lr_request_ids = VALUE #( FOR key IN lt_parent_keys ( sign = 'I' option = 'EQ' low = key ) ).

    " 4. Get the current Maximum StepCount from the Database
    " FIX: Use the exact database type for stepcount to satisfy strict Open SQL checks
    TYPES: BEGIN OF ty_max_step,
             request_id TYPE zrefx_gl-request_id,
             max_step   TYPE zrefx_gl_workin-stepcount,
           END OF ty_max_step.
    DATA lt_db_max TYPE TABLE OF ty_max_step.

    IF lr_request_ids IS NOT INITIAL.
      SELECT request_id, MAX( stepcount ) AS max_step
        FROM zrefx_gl_workin
        WHERE request_id IN @lr_request_ids
        GROUP BY request_id
        INTO TABLE @lt_db_max.
    ENDIF.

    " 5. Calculate new StepCount and assign defaults
    LOOP AT lt_wf_instances INTO ls_wf.

      DATA lv_new_step TYPE n LENGTH 2.

      IF ls_wf-StepCount IS INITIAL.
        " Find current max for this specific parent request
        READ TABLE lt_db_max ASSIGNING FIELD-SYMBOL(<ls_max>) WITH KEY request_id = ls_wf-RequestId.
        IF sy-subrc <> 0.
          " If no previous workflow exists, start tracking at 00
          APPEND VALUE #( request_id = ls_wf-RequestId max_step = '00' ) TO lt_db_max ASSIGNING <ls_max>.
        ENDIF.

        " Assign to numeric var, increment, and write back to preserve state for subsequent loops
        lv_new_step = <ls_max>-max_step.
        lv_new_step += 1.
        <ls_max>-max_step = lv_new_step.
      ELSE.
        lv_new_step = ls_wf-StepCount.
      ENDIF.

      " Append to update table
      APPEND VALUE #(
          %tky           = ls_wf-%tky
          StepCount      = CONV #( lv_new_step )
          SubmissionDate = COND #( WHEN ls_wf-SubmissionDate IS INITIAL
                                   THEN lv_sys_date
                                   ELSE ls_wf-SubmissionDate )
      ) TO lt_wf_update.
    ENDLOOP.

    " 6. Execute single update to the RAP Buffer
    IF lt_wf_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY WorkflowInstance
        UPDATE FIELDS ( StepCount SubmissionDate ) WITH lt_wf_update.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_reqattachment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS updateDmsId FOR MODIFY
       keys FOR ACTION ReqAttachment~updateDmsId RESULT result.

    METHODS download FOR MODIFY
       keys FOR ACTION ReqAttachment~download RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR ReqAttachment RESULT result.

    METHODS setAttachmentDefaults FOR DETERMINE ON MODIFY
       keys FOR ReqAttachment~setAttachmentDefaults.

ENDCLASS.

CLASS lhc_reqattachment IMPLEMENTATION.

  METHOD updateDmsId.

    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
      " LOCAL MODE bypasses the UI lock to update Dmsid and wipe the HANA binary
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY ReqAttachment
        UPDATE FIELDS ( Dmsid Content )
        WITH VALUE #( ( RequestId         = <ls_key>-RequestId
                        AttachmentId      = <ls_key>-AttachmentId
                        Dmsid             = <ls_key>-%param-documentid
                        Content = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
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
    lv_repo_id = zcl_refx_gl_config=>get_instance( )->get_dms_repository_id( ).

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

  METHOD setAttachmentDefaults.

    " 1. Read the newly created attachments to get their Parent Request IDs
    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY ReqAttachment
      FIELDS ( RequestId ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    IF lt_attachments IS INITIAL.
      RETURN.
    ENDIF.

    " 2. Extract unique parent keys to minimize database reads
    DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_gl_request.
    lt_parent_keys = VALUE #( FOR att IN lt_attachments ( RequestId = att-RequestId ) ).
    SORT lt_parent_keys BY RequestId.
    DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING RequestId.

    " 3. Read the parent GovtLand entity to fetch the Initiator ID
    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY GovtLand
      FIELDS ( Initiatorid ) WITH lt_parent_keys
      RESULT DATA(lt_parents).

    " 4. Prepare the update payload
    DATA lt_att_update TYPE TABLE FOR UPDATE zrefx_i_gl_request\\ReqAttachment.

    " Generate the current UTC Timestamp (matches abap.utclong in your table)
    DATA(lv_current_timestamp) = utclong_current( ).

    LOOP AT lt_attachments INTO DATA(ls_att).
      " Find the matching parent record
      READ TABLE lt_parents INTO DATA(ls_parent) WITH KEY entity COMPONENTS RequestId = ls_att-RequestId.
      IF sy-subrc = 0.
        APPEND VALUE #(
          %tky      = ls_att-%tky
          CreatedBy = ls_parent-Initiatorid
          CreatedAt = lv_current_timestamp
        ) TO lt_att_update.
      ENDIF.
    ENDLOOP.

    " 5. Execute the update using LOCAL MODE to bypass UI read-only locks
    IF lt_att_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY ReqAttachment
        UPDATE FIELDS ( CreatedBy CreatedAt ) WITH lt_att_update.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZREFX_I_GL_REQUEST DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR GovtLand RESULT result.

    METHODS setInitialDefaults FOR DETERMINE ON MODIFY
       keys FOR GovtLand~setInitialDefaults.

ENDCLASS.

CLASS lhc_ZREFX_I_GL_REQUEST IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setInitialDefaults.

    " 1. Fetch system date and user details once to optimize performance
    DATA(lv_sys_date)  = cl_abap_context_info=>get_system_date( ).
    DATA(lv_tech_user) = cl_abap_context_info=>get_user_technical_name( ).

    DATA lv_user_name TYPE string.
    TRY.
        lv_user_name = cl_abap_context_info=>get_user_formatted_name( ).
      CATCH cx_abap_context_info_error.
        " Fallback to technical ID if full name is unavailable in the environment
        lv_user_name = lv_tech_user.
    ENDTRY.

    " 2. Read the newly created instances
    READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
       ENTITY GovtLand
       FIELDS ( Requestdate Userid Username ) WITH CORRESPONDING #( keys )
       RESULT DATA(lt_requests).

    CHECK lt_requests IS NOT INITIAL.

    " 3. Update the entities with defaults and technical tracking
    MODIFY ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
      ENTITY GovtLand
      UPDATE FIELDS ( Requestdate Userid Username )
      WITH VALUE #( FOR request IN lt_requests (
          %tky        = request-%tky
          " Only overwrite the date if it was not provided
          Requestdate = COND #( WHEN request-Requestdate IS INITIAL
                                THEN lv_sys_date
                                ELSE request-Requestdate )
          " Unconditionally stamp the technical user
          Userid      = lv_tech_user
          Username    = CONV #( lv_user_name )
      ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZREFX_I_GL_REQUEST DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZREFX_I_GL_REQUEST IMPLEMENTATION.

  METHOD adjust_numbers.

    " =====================================================================
    " 1. ROOT: Government Land Request
    " =====================================================================
    DATA lv_number_raw TYPE cl_numberrange_runtime=>nr_number. "value from number range

    LOOP AT mapped-govtland ASSIGNING FIELD-SYMBOL(<lfs_gl>).

      " Always check if the Request ID is already assigned
      IF <lfs_gl>-RequestId IS INITIAL.

        TRY.
            "-------------------------------------------------------------------------------*
            " Get Next number using Number range Object for Govt. Land Process
            "-------------------------------------------------------------------------------*
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr       = '01'
                object            = 'ZREFX_GLNR'
              IMPORTING
                number            = lv_number_raw
            ).
          CATCH cx_number_ranges INTO DATA(lx_error).  "##NO_HANDLER.
            " Fail fast - if NR fails, the app cannot survive
            RAISE SHORTDUMP lx_error.
        ENDTRY.

        <lfs_gl>-RequestId = |{ CONV i( lv_number_raw ) }|.
        DATA(current_date) = cl_abap_context_info=>get_system_date( ).
        DATA(current_year) = current_date(4).

        <lfs_gl>-RequestId  =  |{ 'GL' }{  current_year }{ <lfs_gl>-RequestId }|.
        CONDENSE <lfs_gl>-RequestId  NO-GAPS.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 2. CHILD: Request Attachments
    " =====================================================================
    LOOP AT mapped-reqattachment ASSIGNING FIELD-SYMBOL(<lfs_ratt>).

      IF <lfs_ratt>-AttachmentId IS INITIAL.

        TRY.
            DATA(lv_attachmentid) = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            " Handle exception: Add message to reported or skip
            CONTINUE.
        ENDTRY.

        DATA(lv_RequestId) = <lfs_ratt>-%tmp-RequestId.

        <lfs_ratt>-RequestId  = lv_RequestId.
        <lfs_ratt>-AttachmentId = lv_attachmentid.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 3. CHILD: Workflow Instance
    " =====================================================================
    LOOP AT mapped-workflowinstance ASSIGNING FIELD-SYMBOL(<lfs_wf>).

      IF <lfs_wf>-LogUuid IS INITIAL.

        TRY.
            <lfs_wf>-LogUuid = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error ##NO_HANDLER.
        ENDTRY.

        <lfs_wf>-RequestId = <lfs_wf>-%tmp-RequestId.

      ENDIF.

    ENDLOOP.

    " =====================================================================
    " 4. CHILD: Site Visit
    " =====================================================================
    LOOP AT mapped-sitevisit ASSIGNING FIELD-SYMBOL(<lfs_sv>).
      IF <lfs_sv>-Id IS INITIAL.
        TRY.
            <lfs_sv>-Id = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent request ID from the temporary buffer
        <lfs_sv>-RequestId = <lfs_sv>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 4.1. GRANDCHILD: Site Visit Attachments
    " =====================================================================
    LOOP AT mapped-sitevisitattachment ASSIGNING FIELD-SYMBOL(<lfs_svatt>).
      IF <lfs_svatt>-SiteVisitAttachmentId IS INITIAL.
        TRY.
            <lfs_svatt>-SiteVisitAttachmentId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent keys from the temporary buffer
        <lfs_svatt>-SiteId    = <lfs_svatt>-%tmp-SiteId.
        <lfs_svatt>-RequestId = <lfs_svatt>-%tmp-RequestId.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 4.2. GRANDCHILD: Site Visit Nomination
    " =====================================================================
    LOOP AT mapped-sitevisitnom ASSIGNING FIELD-SYMBOL(<lfs_svnom>).
      IF <lfs_svnom>-NominationId IS INITIAL.
        TRY.
            <lfs_svnom>-NominationId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.

        " Map the parent keys from the temporary buffer
        <lfs_svnom>-Id        = <lfs_svnom>-%tmp-Id.
        <lfs_svnom>-RequestId = <lfs_svnom>-%tmp-RequestId.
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

  ENDMETHOD.

  METHOD save_modified.

    " =====================================================================
    " VARIABLE DECLARATIONS
    " =====================================================================
    " Variables for DMS Background Process
    DATA: lo_dms_op    TYPE REF TO zcl_refx_bgpf_gl_dms_up,
          lt_dms_queue TYPE zcl_refx_bgpf_gl_dms_up=>tt_context.

    " Variables for SBPA Background Process
    DATA: lo_sbpa_op TYPE REF TO zcl_refx_bgpf_gl_sbpa,
          lo_process TYPE REF TO if_bgmc_process_single_op,
          lx_bgmc    TYPE REF TO cx_bgmc.

    " Keep track of which Govt Land requests were officially 'Submitted' in this transaction
    DATA lt_submitted_requests TYPE TABLE OF zrefx_gl-request_id.

    " =====================================================================
    " 1. TRACK SUBMISSIONS FROM 'CREATE'
    " =====================================================================
    IF create-govtland IS NOT INITIAL.
      LOOP AT create-govtland INTO DATA(ls_gl_create).
        " If the UI immediately passed 'SUBM' on creation
        IF ls_gl_create-Statuscode = '02'.
          APPEND ls_gl_create-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 2. TRACK SUBMISSIONS FROM 'UPDATE' (Draft to Submit Transition)
    " =====================================================================
    IF update-govtland IS NOT INITIAL.
      LOOP AT update-govtland INTO DATA(ls_gl_update).
        " Critical: Check if the UI *actually changed* the status to 'SUBM' during this update
        IF ls_gl_update-%control-Statuscode = if_abap_behv=>mk-on AND ls_gl_update-Statuscode = '02'.
          APPEND ls_gl_update-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 3. QUEUE MAIN REQUEST ATTACHMENTS (On Submission)
    " =====================================================================
    " If any requests were officially submitted, we gather ALL their pending attachments
    IF lt_submitted_requests IS NOT INITIAL.

      READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY GovtLand BY \_RequestAttachments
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
      READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY GovtLand ALL FIELDS
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_full_requests).

      LOOP AT lt_full_requests INTO DATA(ls_full_req).
        TRY.
            lo_sbpa_op = NEW zcl_refx_bgpf_gl_sbpa( ).

            " Set context for the workflow
            lo_sbpa_op->set_context_data(
              requestid   = CONV string( ls_full_req-RequestId )
              submittedby = CONV string( ls_full_req-Initiatorfullname )
            ).

            " Queue the operation in bgPF
            lo_process = cl_bgmc_process_factory=>get_default( )->create( ).
            lo_process->set_name( 'CallGLSBPA' )->set_operation( lo_sbpa_op )->save_for_execution( ).

          CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
        ENDTRY.

      ENDLOOP.

    ENDIF.

    " =====================================================================
    " 5. QUEUE MAIN REQUEST ATTACHMENTS (For Direct API/UI Additions)
    " =====================================================================
    IF create-reqattachment IS NOT INITIAL.

      " 1. Read the parent status to ensure we don't upload Draft files
      DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_gl_request.
      LOOP AT create-reqattachment ASSIGNING FIELD-SYMBOL(<ls_att_keys>).
        APPEND VALUE #( RequestId = <ls_att_keys>-RequestId ) TO lt_parent_keys.
      ENDLOOP.

      SORT lt_parent_keys BY RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING RequestId.

      READ ENTITIES OF zrefx_i_gl_request IN LOCAL MODE
        ENTITY GovtLand FIELDS ( Statuscode )
        WITH lt_parent_keys RESULT DATA(lt_parents).

      DATA lt_dms_create_api TYPE zcl_refx_bgpf_gl_dms_up=>tt_context.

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
                        digisignid   = <lfs_digi_att>-DigisignId
                        attachmentid = <lfs_digi_att>-DigitalAttachmentId
                        content      = <lfs_digi_att>-Content
                        filename     = <lfs_digi_att>-Filename
                        mimetype     = <lfs_digi_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 8. EXECUTE UNIFIED BGPF BACKGROUND UPLOAD
    " =====================================================================
    IF lt_dms_queue IS NOT INITIAL.
      TRY.
          lo_dms_op = NEW zcl_refx_bgpf_gl_dms_up( ).
          lo_dms_op->set_context_data( it_context = lt_dms_queue ).

          cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'GL_Universal_DMS_Upload'
            )->set_operation( lo_dms_op
            )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDIF.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
