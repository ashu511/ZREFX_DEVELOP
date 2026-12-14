CLASS zcl_refx_bgpf_lnd_ecc_up DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_bgmc_op_single .
    INTERFACES if_serializable_object .
    INTERFACES if_bgmc_operation .

    TYPES: tt_land_audit TYPE STANDARD TABLE OF zrefx_cl_update_land_audit=>tys_zrefx_land_audit WITH DEFAULT KEY.

    METHODS set_data
      IMPORTING
        it_land_data TYPE tt_land_audit.

  PRIVATE SECTION.
    DATA mt_land_data TYPE tt_land_audit.
ENDCLASS.



CLASS ZCL_REFX_BGPF_LND_ECC_UP IMPLEMENTATION.


  METHOD set_data.
    mt_land_data = it_land_data.
  ENDMETHOD.


  METHOD if_bgmc_op_single~execute.
    DATA: lo_destination  TYPE REF TO if_http_destination,
          lo_http_client  TYPE REF TO if_web_http_client,
          lo_client_proxy TYPE REF TO /iwbep/if_cp_client_proxy,
          lo_request      TYPE REF TO /iwbep/if_cp_request_create.

    TRY.
        " 1. Establish connection via BTP Destination 'refx_gw_ba'
        lo_destination = cl_http_destination_provider=>create_by_cloud_destination(
                           i_name = 'refx_gw_ba' ).

        lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).

        " 2. Initialize the OData Client Proxy using your project's pattern
        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
          EXPORTING
            is_proxy_model_key        = VALUE #( repository_id        = 'DEFAULT'
                                                 proxy_model_id       = 'ZREFX_SCM_UPDATE_LAND_AUDIT'
                                                 proxy_model_version  = '0001' )
            io_http_client            = lo_http_client
            iv_relative_service_root  = '/sap/opu/odata/sap/ZREFX_API_LAND_AUDIT_SRV/'
        ).

        " 3. Process and POST each Land record to ECC
        LOOP AT mt_land_data INTO DATA(ls_business_data).

          lo_request = lo_client_proxy->create_resource_for_entity_set(
                         zrefx_cl_update_land_audit=>gcs_entity_set-zrefx_land_auditset
                       )->create_request_for_create( ).

          lo_request->set_business_data( ls_business_data ).
          lo_request->execute( ).

        ENDLOOP.

      CATCH cx_http_dest_provider_error
                  cx_web_http_client_error
                  /iwbep/cx_gateway
                  cx_bgmc INTO DATA(lx_error).

        " Re-raise using the concrete subclass to trigger bgPF retry
        RAISE EXCEPTION NEW cx_bgmc_operation( previous       = lx_error
                                               retry_settings = VALUE #( delay_time = 60 do_retry = abap_true )
                                               ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
