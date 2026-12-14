CLASS zcl_refx_bgpf_jrr_sbpa DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS set_context_data
      IMPORTING requestid   TYPE string
                submittedby TYPE string OPTIONAL.

    INTERFACES if_serializable_object .
    INTERFACES if_bgmc_operation .
    INTERFACES if_bgmc_op_single .

  PROTECTED SECTION.

  PRIVATE SECTION.

    TYPES: BEGIN OF ty_context_data,
             jrr_id    TYPE string,
             inbox_url TYPE string,
           END OF ty_context_data,

           BEGIN OF ty_sbpa_payload,
             definition_id TYPE string,
             context       TYPE ty_context_data,
           END OF ty_sbpa_payload.

    DATA: gs_context     TYPE ty_context_data,
          mv_requestid   TYPE string,
          mv_submittedby TYPE string.

ENDCLASS.



CLASS zcl_refx_bgpf_jrr_sbpa IMPLEMENTATION.


  METHOD if_bgmc_op_single~execute.

    " =====================================================================
    " 1. CONFIGURATION (USING SINGLETON)
    " =====================================================================
    DATA(lo_config)    = zcl_refx_jrr_config=>get_instance( ).
    DATA(lv_btp_dest)  = lo_config->get_sbpa_destination( ).
    DATA(lv_wf_def)    = lo_config->get_wf_definition_id( ).
    DATA(lv_env_id)    = lo_config->get_wf_environment_id( ).
    DATA(lv_api_key)   = lo_config->get_sbpa_api_key( ).
    DATA(lv_inbox_url) = lo_config->get_sbpa_inbox_url( ).

    gs_context-inbox_url = lv_inbox_url.

    DATA(ls_payload) = VALUE ty_sbpa_payload(
      definition_id = lv_wf_def
      context       = gs_context
    ).

    " =====================================================================
    " 2. JSON SERIALIZATION
    " =====================================================================
    DATA(lv_json) = /ui2/cl_json=>serialize(
      data          = ls_payload
      compress      = abap_true
      pretty_name   = /ui2/cl_json=>pretty_mode-camel_case
      name_mappings = VALUE /ui2/cl_json=>name_mappings(
                        ( abap = 'JRR_ID'    json = 'JDR_ID' )
                        ( abap = 'INBOX_URL' json = 'INBOXURL' )
                      )
    ).

    " =====================================================================
    " 3. HTTP CLIENT CALL TO SBPA
    " =====================================================================
    TRY.
        DATA(lo_destination) = cl_http_destination_provider=>create_by_cloud_destination(
          i_name = lv_btp_dest ).

        DATA(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination(
          i_destination = lo_destination ).

        DATA(lo_request) = lo_http_client->get_http_request( ).
        lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'irpa-api-key' i_value = lv_api_key ).
        lo_request->set_uri_path( '/workflow/rest/v1/workflow-instances' ).
        lo_request->set_query( query = |environmentId={ lv_env_id }| ).
        lo_request->set_text( lv_json ).

        DATA(lo_response) = lo_http_client->execute( if_web_http_client=>post ).
        DATA(lv_status) = lo_response->get_status( ).
        DATA(lv_response_body) = lo_response->get_text( ).

        " =====================================================================
        " 4. LOG INITIAL WORKFLOW RECORD IN ZREFX_JRR_WF
        " =====================================================================
        IF lv_status-code = 200 OR lv_status-code = 201 OR lv_status-code = 202.
          TYPES: BEGIN OF ty_sbpa_response,
                   id     TYPE string,
                   status TYPE string,
                 END OF ty_sbpa_response.
          DATA ls_response TYPE ty_sbpa_response.

          /ui2/cl_json=>deserialize(
            EXPORTING json = lv_response_body
            CHANGING  data = ls_response
          ).

          IF ls_response-id IS NOT INITIAL.
            MODIFY ENTITIES OF zrefx_i_jrr_req
              ENTITY JrrRequest
                CREATE BY \_WorkflowInfo
                FIELDS ( ApprovalStep ApprovalStepDesc WfInstanceId CurrentStatus CurrentOwner SubmissionDate )
                WITH VALUE #( ( RequestId = mv_requestid
                                %target   = VALUE #( ( %cid               = 'INIT_JRR_WF'
                                                       ApprovalStep       = '0'
                                                       ApprovalStepDesc   = 'TRIGGERED'
                                                       WfInstanceId       = ls_response-id
                                                       CurrentStatus      = 'SUBMITTED'
                                                       CurrentOwner       = mv_submittedby
                                                       SubmissionDate     = cl_abap_context_info=>get_system_date( ) ) ) ) )
              REPORTED DATA(ls_reported)
              FAILED DATA(ls_failed).
          ENDIF.
        ENDIF.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest) ##NO_HANDLER.
      CATCH cx_web_http_client_error INTO DATA(lx_http) ##NO_HANDLER.
    ENDTRY.

  ENDMETHOD.


  METHOD set_context_data.

    mv_requestid      = requestid.
    mv_submittedby    = submittedby.
    gs_context-jrr_id = requestid.

  ENDMETHOD.
ENDCLASS.
