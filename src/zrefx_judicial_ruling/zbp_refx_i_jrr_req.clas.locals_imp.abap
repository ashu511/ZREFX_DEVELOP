CLASS lhc_reminders DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS validateReminder FOR VALIDATE ON SAVE
       keys FOR Reminders~validateReminder.

ENDCLASS.

CLASS lhc_reminders IMPLEMENTATION.

  METHOD validateReminder.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
          ENTITY Reminders
            FIELDS ( Channel MobileNumber Email InitialSent FirstReminderSent FinalReminderSent )
            WITH CORRESPONDING #( keys )
          RESULT DATA(lt_reminders).

    LOOP AT lt_reminders INTO DATA(ls_rem).
      DATA(lv_channel) = to_upper( ls_rem-Channel ).

      " 1. Channel must be SMS or EMAIL
      IF lv_channel <> 'SMS' AND lv_channel <> 'EMAIL'.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky             = ls_rem-%tky
          %element-Channel = if_abap_behv=>mk-on
          %msg             = new_message_with_text(
                               severity = if_abap_behv_message=>severity-error
                               text     = 'Channel must be either SMS or EMAIL.' )
        ) TO reported-reminders.
      ENDIF.

      " 2. Channel-specific contact exclusivity
      IF lv_channel = 'SMS' AND ls_rem-Email IS NOT INITIAL.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky           = ls_rem-%tky
          %element-Email = if_abap_behv=>mk-on
          %msg           = new_message_with_text(
                             severity = if_abap_behv_message=>severity-error
                             text     = 'Email is not allowed for SMS reminders; only Mobile Number can be maintained.' )
        ) TO reported-reminders.
      ENDIF.

      IF lv_channel = 'EMAIL' AND ls_rem-MobileNumber IS NOT INITIAL.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky                  = ls_rem-%tky
          %element-MobileNumber = if_abap_behv=>mk-on
          %msg                  = new_message_with_text(
                                    severity = if_abap_behv_message=>severity-error
                                    text     = 'Mobile Number is not allowed for EMAIL reminders; only Email can be maintained.' )
        ) TO reported-reminders.
      ENDIF.

      " 3. Progress flags must be 'X' or blank
      IF ls_rem-InitialSent IS NOT INITIAL AND ls_rem-InitialSent <> 'X'.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky                 = ls_rem-%tky
          %element-InitialSent = if_abap_behv=>mk-on
          %msg                 = new_message_with_text(
                                   severity = if_abap_behv_message=>severity-error
                                   text     = 'Reminder flag must be X or blank.' )
        ) TO reported-reminders.
      ENDIF.

      IF ls_rem-FirstReminderSent IS NOT INITIAL AND ls_rem-FirstReminderSent <> 'X'.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky                       = ls_rem-%tky
          %element-FirstReminderSent = if_abap_behv=>mk-on
          %msg                       = new_message_with_text(
                                         severity = if_abap_behv_message=>severity-error
                                         text     = 'Reminder flag must be X or blank.' )
        ) TO reported-reminders.
      ENDIF.

      IF ls_rem-FinalReminderSent IS NOT INITIAL AND ls_rem-FinalReminderSent <> 'X'.
        APPEND VALUE #( %tky = ls_rem-%tky ) TO failed-reminders.
        APPEND VALUE #(
          %tky                       = ls_rem-%tky
          %element-FinalReminderSent = if_abap_behv=>mk-on
          %msg                       = new_message_with_text(
                                         severity = if_abap_behv_message=>severity-error
                                         text     = 'Reminder flag must be X or blank.' )
        ) TO reported-reminders.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_JrrRequest DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR JrrRequest RESULT result.

    METHODS setInitialValues FOR DETERMINE ON MODIFY
      IMPORTING keys FOR JrrRequest~setInitialValues.

ENDCLASS.

CLASS lhc_JrrRequest IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setInitialValues.

    DATA lt_update TYPE TABLE FOR UPDATE zrefx_i_jrr_req\\JrrRequest.

    DATA(lv_today) = cl_abap_context_info=>get_system_date( ).

    LOOP AT keys INTO DATA(ls_key).
      APPEND VALUE #( %tky                 = ls_key-%tky
                      RequestDate          = lv_today
                      %control-RequestDate = if_abap_behv=>mk-on ) TO lt_update.
    ENDLOOP.

    IF lt_update IS NOT INITIAL.
      MODIFY ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY JrrRequest
        UPDATE FROM lt_update.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_ReInfo DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS validateUniqueReInfo FOR VALIDATE ON SAVE
      IMPORTING keys FOR ReInfo~validateUniqueReInfo.

ENDCLASS.

CLASS lhc_ReInfo IMPLEMENTATION.

  METHOD validateUniqueReInfo.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY ReInfo BY \_JrrRequest
        FIELDS ( RequestId )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_parents).

    IF lt_parents IS INITIAL.
      RETURN.
    ENDIF.

    SORT lt_parents BY %tky.
    DELETE ADJACENT DUPLICATES FROM lt_parents COMPARING %tky.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY JrrRequest BY \_ReInfo
        FIELDS ( RequestId InfoCode )
        WITH VALUE #( FOR ls_p IN lt_parents ( %tky = ls_p-%tky ) )
      RESULT DATA(lt_all_reinfo)
      LINK DATA(lt_reinfo_links).

    LOOP AT lt_parents INTO DATA(ls_parent).
      DATA lt_parent_infos LIKE lt_all_reinfo.
      CLEAR lt_parent_infos.

      LOOP AT lt_reinfo_links INTO DATA(ls_link) WHERE source-%tky = ls_parent-%tky.
        READ TABLE lt_all_reinfo INTO DATA(ls_info_item) WITH KEY entity COMPONENTS %tky = ls_link-target-%tky.
        IF sy-subrc = 0 AND ls_info_item-InfoCode <> '99' AND ls_info_item-InfoCode IS NOT INITIAL.
          APPEND ls_info_item TO lt_parent_infos.
        ENDIF.
      ENDLOOP.

      SORT lt_parent_infos BY InfoCode.
      DATA lv_prev_code TYPE zrefx_de_jrr_reinfo.
      CLEAR lv_prev_code.

      LOOP AT lt_parent_infos INTO DATA(ls_info).
        IF lv_prev_code IS NOT INITIAL AND ls_info-InfoCode = lv_prev_code.
          APPEND VALUE #( %tky = ls_info-%tky ) TO failed-reinfo.
          APPEND VALUE #( %tky              = ls_info-%tky
                          %element-infocode = if_abap_behv=>mk-on
                          %msg              = new_message_with_text(
                                                severity = if_abap_behv_message=>severity-error
                                                text     = |Real Estate Info option '{ ls_info-InfoCode }' can only be selected once.| )
                        ) TO reported-reinfo.
        ENDIF.
        lv_prev_code = ls_info-InfoCode.
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_Attachments DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR Attachments RESULT result.

    METHODS downloadAttachment FOR MODIFY
      IMPORTING keys FOR ACTION Attachments~downloadAttachment RESULT result.

    METHODS updateDmsId FOR MODIFY
      IMPORTING keys FOR ACTION Attachments~updateDmsId RESULT result.

ENDCLASS.

CLASS lhc_Attachments IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD downloadAttachment.

    DATA(lo_cmis_client) = cl_cmis_client_factory2=>get_instance( ).

    DATA: lv_repo_id    TYPE string,
          lv_documentid TYPE string.

    lv_repo_id = zcl_refx_jrr_config=>get_instance( )->get_dms_repository_id( ).

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).

      lv_documentid = <ls_key>-%param-documentid.

      IF lv_documentid IS INITIAL.
        CONTINUE.
      ENDIF.

      TRY.
          CALL METHOD lo_cmis_client->get_content_stream
            EXPORTING
              iv_repository_id = lv_repo_id
              iv_object_id     = lv_documentid
            IMPORTING
              es_content       = DATA(lv_content).

          APPEND VALUE #(
            %cid   = <ls_key>-%cid
            %param = VALUE #( content = lv_content-stream )
          ) TO result.

        CATCH cx_cmis_object_not_found.
          APPEND VALUE #( %cid        = <ls_key>-%cid
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-attachments.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Document not found or already deleted in DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-attachments.

        CATCH cx_cmis_root INTO DATA(lx_cmis) ##NO_HANDLER.
          APPEND VALUE #( %cid        = <ls_key>-%cid
                          %fail-cause = if_abap_behv=>cause-not_found ) TO failed-attachments.

          APPEND VALUE #( %cid = <ls_key>-%cid
                          %msg = new_message_with_text(
                                   text     = 'Failed to download document from DMS.'
                                   severity = if_abap_behv_message=>severity-error )
                        ) TO reported-attachments.
      ENDTRY.

    ENDLOOP.

  ENDMETHOD.

  METHOD updateDmsId.

    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<lfs_key>).
      MODIFY ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY Attachments
        UPDATE FIELDS ( DmsId Content )
        WITH VALUE #( ( RequestId    = <lfs_key>-RequestId
                        AttachmentId = <lfs_key>-AttachmentId
                        DmsId        = <lfs_key>-%param-documentid
                        Content      = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY Attachments ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc_WorkflowInfo DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS setStepCount FOR DETERMINE ON MODIFY
      IMPORTING keys FOR WorkflowInfo~setStepCount.

    METHODS updateParentStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR WorkflowInfo~updateParentStatus.

ENDCLASS.

CLASS lhc_WorkflowInfo IMPLEMENTATION.

  METHOD setStepCount.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY WorkflowInfo
        FIELDS ( RequestId StepCount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_items).

    DELETE lt_wf_items WHERE StepCount IS NOT INITIAL.
    IF lt_wf_items IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lt_parents) = lt_wf_items.
    SORT lt_parents BY RequestId.
    DELETE ADJACENT DUPLICATES FROM lt_parents COMPARING RequestId.

    IF lt_parents IS NOT INITIAL.

      SELECT db~request_id, MAX( db~step_count ) AS max_step
        FROM zrefx_jrr_wf AS db
        INNER JOIN @lt_parents AS parents
          ON db~request_id = parents~RequestId
        GROUP BY db~request_id
        INTO TABLE @DATA(lt_max_steps).

      DATA lt_update TYPE TABLE FOR UPDATE zrefx_i_jrr_req\\WorkflowInfo.

      LOOP AT lt_parents INTO DATA(ls_parent).
        READ TABLE lt_max_steps WITH KEY request_id = ls_parent-RequestId INTO DATA(ls_max).
        DATA(lv_current_step) = COND i( WHEN sy-subrc = 0 THEN ls_max-max_step ELSE 0 ).

        LOOP AT lt_wf_items ASSIGNING FIELD-SYMBOL(<fs_wf>) USING KEY entity WHERE RequestId = ls_parent-RequestId.
          lv_current_step += 1.

          DATA(lv_padded_step) = |{ lv_current_step WIDTH = 2 ALIGN = RIGHT PAD = '0' }|.

          APPEND VALUE #( %tky      = <fs_wf>-%tky
                          StepCount = lv_padded_step ) TO lt_update.
        ENDLOOP.
      ENDLOOP.

      IF lt_update IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
          ENTITY WorkflowInfo
            UPDATE FIELDS ( StepCount )
            WITH lt_update.
      ENDIF.
    ENDIF.

  ENDMETHOD.

  METHOD updateParentStatus.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY WorkflowInfo
      FIELDS ( RequestId CurrentStatus DecisionOutcome ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_wf_logs).

    DATA lt_parent_update TYPE TABLE FOR UPDATE zrefx_i_jrr_req.

    LOOP AT lt_wf_logs INTO DATA(ls_wf_log).

      DATA lv_new_parent_status TYPE zrefx_de_status.
      CLEAR lv_new_parent_status.

      DATA(lv_status)  = to_upper( CONV string( ls_wf_log-CurrentStatus ) ).
      DATA(lv_outcome) = to_upper( CONV string( ls_wf_log-DecisionOutcome ) ).

      " Active ZREFX_DO_STATUS codes in DV3:
      "   01 = Draft, 02 = In Process, 03 = Completed,
      "   04 = Rejected, 05 = Cancelled, 06 = Closed

      IF lv_status = 'REJECTED' OR lv_status = 'REJECT'
         OR lv_outcome = 'REJECTED' OR lv_outcome = 'REJECT'.
        lv_new_parent_status = '04'. " Rejected

      ELSEIF lv_status = 'CLOSED_PAYMENT_PROCESSED' OR lv_status = 'CASE_CLOSED_PAYMENT_PROCESSED'
             OR lv_outcome = 'CLOSED_PAYMENT_PROCESSED' OR lv_outcome = 'CASE_CLOSED_PAYMENT_PROCESSED'.
        " TODO: Replace '06' (Closed) once dedicated JRR status 'Case Closed - Payment Processed' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '06'.

      ELSEIF lv_status = 'CLOSED_NO_RESPONSE' OR lv_status = 'CASE_CLOSED_NO_RESPONSE'
             OR lv_outcome = 'CLOSED_NO_RESPONSE' OR lv_outcome = 'CASE_CLOSED_NO_RESPONSE'.
        " TODO: Replace '06' (Closed) once dedicated JRR status 'Case Closed - No Response' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '06'.

      ELSEIF lv_status = 'PAYMENT_PROCESSED' OR lv_status = 'CASE_LOST_PAYMENT_PROCESSED'
             OR lv_outcome = 'PAYMENT_PROCESSED' OR lv_outcome = 'CASE_LOST_PAYMENT_PROCESSED'.
        " TODO: Replace '02' (In Process) once dedicated JRR status 'Case Lost - Payment Processed' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '02'.

      ELSEIF lv_status = 'NO_RESPONSE' OR lv_status = 'CASE_LOST_NO_RESPONSE'
             OR lv_outcome = 'NO_RESPONSE' OR lv_outcome = 'CASE_LOST_NO_RESPONSE'.
        " TODO: Replace '02' (In Process) once dedicated JRR status 'Case Lost - No Response' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '02'.

      ELSEIF lv_status = 'LOST' OR lv_status = 'CASE_LOST' OR lv_status = 'CASE LOST' OR lv_status = 'CASE_LOST_IN_PROGRESS'
             OR lv_outcome = 'LOST' OR lv_outcome = 'CASE_LOST' OR lv_outcome = 'CASE LOST' OR lv_outcome = 'CASE_LOST_IN_PROGRESS'.
        " TODO: Replace '02' (In Process) once dedicated JRR status 'Case Lost - In Progress' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '02'.

      ELSEIF lv_status = 'WON' OR lv_status = 'CASE_WON' OR lv_status = 'CASE WON' OR lv_status = 'COMPLETED' OR lv_status = 'APPROVED'
             OR lv_outcome = 'WON' OR lv_outcome = 'CASE_WON' OR lv_outcome = 'CASE WON' OR lv_outcome = 'COMPLETED' OR lv_outcome = 'APPROVED'.
        " TODO: Replace '03' (Completed) if dedicated JRR status 'Case Won and Closed' is added to ZREFX_DO_STATUS
        lv_new_parent_status = '03'.

      ENDIF.

      IF lv_new_parent_status IS NOT INITIAL.
        APPEND VALUE #( %tky       = VALUE #( RequestId = ls_wf_log-RequestId )
                        Statuscode = lv_new_parent_status ) TO lt_parent_update.
      ENDIF.
    ENDLOOP.

    IF lt_parent_update IS NOT INITIAL.
      SORT lt_parent_update BY %tky-RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_update COMPARING %tky-RequestId.

      MODIFY ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY JrrRequest
        UPDATE FIELDS ( Statuscode ) WITH lt_parent_update.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_TaskAttachments DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS updateDmsId FOR MODIFY
      IMPORTING keys FOR ACTION TaskAttachments~updateDmsId RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR TaskAttachments RESULT result.

ENDCLASS.

CLASS lhc_TaskAttachments IMPLEMENTATION.

  METHOD updateDmsId.

    DATA lv_empty_content TYPE xstring.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<lfs_key>).
      MODIFY ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY TaskAttachments
        UPDATE FIELDS ( DmsId Content )
        WITH VALUE #( ( RequestId    = <lfs_key>-RequestId
                        AttachmentId = <lfs_key>-AttachmentId
                        DmsId        = <lfs_key>-%param-documentid
                        Content      = lv_empty_content ) ).
    ENDLOOP.

    READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
      ENTITY TaskAttachments ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_attachments).

    result = VALUE #( FOR att IN lt_attachments ( %tky = att-%tky %param = att ) ).

  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZREFX_I_JRR_REQ DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZREFX_I_JRR_REQ IMPLEMENTATION.

  METHOD adjust_numbers.

    " =====================================================================
    " 1. ROOT: Judicial Rulings Request (JRRYYYYXXXX)
    " =====================================================================
    DATA lv_number_raw TYPE cl_numberrange_runtime=>nr_number.

    LOOP AT mapped-jrrrequest ASSIGNING FIELD-SYMBOL(<lfs_jrr>).
      IF <lfs_jrr>-RequestId IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr = '01'
                object      = 'ZREFX_JRNR'
              IMPORTING
                number      = lv_number_raw
            ).
          CATCH cx_number_ranges INTO DATA(lx_error).
            RAISE SHORTDUMP lx_error.
        ENDTRY.

        DATA(lv_num)   = |{ CONV i( lv_number_raw ) }|.
        DATA(lv_today) = cl_abap_context_info=>get_system_date( ).
        DATA(lv_year)  = lv_today(4).
        <lfs_jrr>-RequestId = |JRR{ lv_year }{ lv_num }|.
        CONDENSE <lfs_jrr>-RequestId NO-GAPS.
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 2. CHILD 1: Real Estate Info Requested
    " =====================================================================
    LOOP AT mapped-reinfo ASSIGNING FIELD-SYMBOL(<lfs_reinfo>).
      IF <lfs_reinfo>-ReinfoId IS INITIAL.
        TRY.
            <lfs_reinfo>-ReinfoId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.
        <lfs_reinfo>-RequestId = COND #( WHEN <lfs_reinfo>-%tmp-RequestId IS NOT INITIAL
                                         THEN <lfs_reinfo>-%tmp-RequestId
                                         ELSE <lfs_reinfo>-RequestId ).
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 3. CHILD 2: Request Attachments
    " =====================================================================
    LOOP AT mapped-attachments ASSIGNING FIELD-SYMBOL(<lfs_att>).
      IF <lfs_att>-AttachmentId IS INITIAL.
        TRY.
            <lfs_att>-AttachmentId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.
        <lfs_att>-RequestId = COND #( WHEN <lfs_att>-%tmp-RequestId IS NOT INITIAL
                                      THEN <lfs_att>-%tmp-RequestId
                                      ELSE <lfs_att>-RequestId ).
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 4. CHILD 3: Workflow Information (Logs)
    " =====================================================================
    LOOP AT mapped-workflowinfo ASSIGNING FIELD-SYMBOL(<lfs_wf>).
      IF <lfs_wf>-LogUuid IS INITIAL.
        TRY.
            <lfs_wf>-LogUuid = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.
        <lfs_wf>-RequestId = COND #( WHEN <lfs_wf>-%tmp-RequestId IS NOT INITIAL
                                     THEN <lfs_wf>-%tmp-RequestId
                                     ELSE <lfs_wf>-RequestId ).
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 5. CHILD 4: Task Attachments
    " =====================================================================
    LOOP AT mapped-taskattachments ASSIGNING FIELD-SYMBOL(<lfs_tskatt>).
      IF <lfs_tskatt>-AttachmentId IS INITIAL.
        TRY.
            <lfs_tskatt>-AttachmentId = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
            CONTINUE.
        ENDTRY.
        <lfs_tskatt>-RequestId = COND #( WHEN <lfs_tskatt>-%tmp-RequestId IS NOT INITIAL
                                         THEN <lfs_tskatt>-%tmp-RequestId
                                         ELSE <lfs_tskatt>-RequestId ).
      ENDIF.
    ENDLOOP.

    " =====================================================================
    " 6. CHILD 5: SMS & Email Reminders
    " =====================================================================
    LOOP AT mapped-reminders ASSIGNING FIELD-SYMBOL(<lfs_rem>).
      <lfs_rem>-RequestId = COND #( WHEN <lfs_rem>-%tmp-RequestId IS NOT INITIAL
                                    THEN <lfs_rem>-%tmp-RequestId
                                    ELSE <lfs_rem>-RequestId ).
      <lfs_rem>-Channel   = to_upper( COND #( WHEN <lfs_rem>-%tmp-Channel IS NOT INITIAL
                                              THEN <lfs_rem>-%tmp-Channel
                                              ELSE <lfs_rem>-Channel ) ).
    ENDLOOP.

  ENDMETHOD.

  METHOD save_modified.

    DATA: lo_dms_op    TYPE REF TO zcl_refx_bgpf_jrr_dms_up,
          lt_dms_queue TYPE zcl_refx_bgpf_jrr_dms_up=>tt_context.

    DATA: lo_sbpa_op TYPE REF TO zcl_refx_bgpf_jrr_sbpa,
          lo_process TYPE REF TO if_bgmc_process_single_op,
          lx_bgmc    TYPE REF TO cx_bgmc.

    DATA lt_submitted_requests TYPE TABLE OF zrefx_jrr_req-request_id.

    " =====================================================================
    " 1. TRACK SUBMISSIONS FROM 'CREATE' & 'UPDATE'
    " =====================================================================
    IF create-jrrrequest IS NOT INITIAL.
      LOOP AT create-jrrrequest INTO DATA(ls_jrr_create).
        IF ls_jrr_create-Statuscode = '02'.
          APPEND ls_jrr_create-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    IF update-jrrrequest IS NOT INITIAL.
      LOOP AT update-jrrrequest INTO DATA(ls_jrr_update).
        IF ls_jrr_update-%control-Statuscode = if_abap_behv=>mk-on AND ls_jrr_update-Statuscode = '02'.
          APPEND ls_jrr_update-RequestId TO lt_submitted_requests.
        ENDIF.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 2. QUEUE REQUEST ATTACHMENTS & TRIGGER SBPA (On Submission)
    " =====================================================================
    IF lt_submitted_requests IS NOT INITIAL.

      READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY JrrRequest BY \_Attachments
        FIELDS ( RequestId AttachmentId Filename Mimetype Content )
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_attachments_to_upload).

      LOOP AT lt_attachments_to_upload INTO DATA(ls_att).
        IF ls_att-Content IS NOT INITIAL.
          APPEND VALUE #( entity_type  = 'REQ'
                          requestid    = ls_att-RequestId
                          attachmentid = ls_att-AttachmentId
                          content      = ls_att-Content
                          filename     = ls_att-Filename
                          mimetype     = ls_att-Mimetype ) TO lt_dms_queue.
        ENDIF.
      ENDLOOP.

      READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY JrrRequest ALL FIELDS
        WITH VALUE #( FOR req IN lt_submitted_requests ( RequestId = req ) )
        RESULT DATA(lt_full_requests).

      LOOP AT lt_full_requests INTO DATA(ls_full_req).
        TRY.
            lo_sbpa_op = NEW zcl_refx_bgpf_jrr_sbpa( ).

            lo_sbpa_op->set_context_data(
              requestid   = CONV string( ls_full_req-RequestId )
              submittedby = CONV string( ls_full_req-InitiatorFullName )
            ).

            lo_process = cl_bgmc_process_factory=>get_default( )->create( ).
            lo_process->set_name( 'CallJrrSBPA' )->set_operation( lo_sbpa_op )->save_for_execution( ).

          CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
        ENDTRY.
      ENDLOOP.

    ENDIF.

    " =====================================================================
    " 3. QUEUE DIRECT REQUEST ATTACHMENTS (Skip Duplicates & Draft Parents)
    " =====================================================================
    IF create-attachments IS NOT INITIAL.

      DATA lt_parent_keys TYPE TABLE FOR READ IMPORT zrefx_i_jrr_req.
      LOOP AT create-attachments ASSIGNING FIELD-SYMBOL(<ls_att_keys>).
        APPEND VALUE #( RequestId = <ls_att_keys>-RequestId ) TO lt_parent_keys.
      ENDLOOP.

      SORT lt_parent_keys BY RequestId.
      DELETE ADJACENT DUPLICATES FROM lt_parent_keys COMPARING RequestId.

      READ ENTITIES OF zrefx_i_jrr_req IN LOCAL MODE
        ENTITY JrrRequest FIELDS ( Statuscode )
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

        APPEND VALUE #( entity_type  = 'REQ'
                        requestid    = <lfs_req_att>-RequestId
                        attachmentid = <lfs_req_att>-AttachmentId
                        content      = <lfs_req_att>-Content
                        filename     = <lfs_req_att>-Filename
                        mimetype     = <lfs_req_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 4. QUEUE TASK ATTACHMENTS
    " =====================================================================
    IF create-taskattachments IS NOT INITIAL.
      LOOP AT create-taskattachments ASSIGNING FIELD-SYMBOL(<lfs_tsk_att>).
        IF <lfs_tsk_att>-Content IS INITIAL.
          CONTINUE.
        ENDIF.

        APPEND VALUE #( entity_type  = 'TSK'
                        requestid    = <lfs_tsk_att>-RequestId
                        attachmentid = <lfs_tsk_att>-AttachmentId
                        content      = <lfs_tsk_att>-Content
                        filename     = <lfs_tsk_att>-Filename
                        mimetype     = <lfs_tsk_att>-Mimetype ) TO lt_dms_queue.
      ENDLOOP.
    ENDIF.

    " =====================================================================
    " 5. EXECUTE UNIFIED BGPF DMS UPLOAD
    " =====================================================================
    IF lt_dms_queue IS NOT INITIAL.
      TRY.
          lo_dms_op = NEW zcl_refx_bgpf_jrr_dms_up( ).
          lo_dms_op->set_context_data( it_context = lt_dms_queue ).

          cl_bgmc_process_factory=>get_default( )->create(
            )->set_name( 'JRR_Universal_DMS_Upload'
            )->set_operation( lo_dms_op
            )->save_for_execution( ).

        CATCH cx_bgmc INTO lx_bgmc ##NO_HANDLER.
      ENDTRY.
    ENDIF.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.

