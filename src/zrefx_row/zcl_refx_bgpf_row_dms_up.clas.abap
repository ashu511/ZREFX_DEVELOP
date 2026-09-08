CLASS zcl_refx_bgpf_row_dms_up  DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: BEGIN OF ty_context,
             entity_type          TYPE string,
             requestid            TYPE string,
             siteid               TYPE sysuuid_x16,      " Mandatory for Site Visit
             digisignid           TYPE sysuuid_x16,      " Mandatory for DigiSign
             landclassificationid TYPE sysuuid_x16,
             attachmentid         TYPE sysuuid_x16,
             content              TYPE xstring,
             filename             TYPE string,
             mimetype             TYPE string,
             documentid           TYPE string,
           END OF ty_context,
           tt_context TYPE STANDARD TABLE OF ty_context WITH EMPTY KEY.

    METHODS set_context_data
      IMPORTING it_context TYPE tt_context.

    INTERFACES if_bgmc_operation .
    INTERFACES if_bgmc_op_single .
    INTERFACES if_serializable_object .

  PROTECTED SECTION.

  PRIVATE SECTION.

    DATA mt_context_data TYPE tt_context.

ENDCLASS.


CLASS zcl_refx_bgpf_row_dms_up  IMPLEMENTATION.


  METHOD if_bgmc_op_single~execute.

    DATA: lt_properties  TYPE cmis_t_client_property,
          lo_cmis_client TYPE REF TO if_cmis_client,
          ls_content     TYPE cmis_s_content_raw,
          lv_repo_id     TYPE string.

    IF mt_context_data IS INITIAL.
      RETURN.
    ENDIF.

    " Get Client and Repository once outside the loop
    CALL METHOD cl_cmis_client_factory2=>get_instance
      RECEIVING
        ro_client = lo_cmis_client.

    " Using your BTP config table (matching the Complaints app pattern)
    lv_repo_id = zcl_refx_row_config=>get_instance( )->get_dms_repository_id( ).

    lo_cmis_client->get_repository_info(
      EXPORTING iv_repository_id   = lv_repo_id
      IMPORTING es_repository_info = DATA(ls_repository) ).

    DATA(ls_first_item) = mt_context_data[ 1 ].

    " =====================================================================
    " TIER 1: Government Land App (Static Application Folder)
    " =====================================================================
    DATA(lv_l1_path) = |/ROWLandApp|.
    DATA lv_l1_id TYPE string.

    TRY.

        lo_cmis_client->get_object_by_path(
          EXPORTING iv_repository_id = ls_repository-id
                    iv_path          = lv_l1_path
          IMPORTING es_object        = DATA(ls_l1_obj) ).
        lv_l1_id = VALUE #( ls_l1_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).

      CATCH cx_cmis_object_not_found.

        CLEAR lt_properties.
        APPEND VALUE #( id = cl_cmis_property_ids=>object_type_id values = VALUE #( ( string_value = cl_cmis_constants=>base_type_id-cmis_folder ) ) ) TO lt_properties.
        APPEND VALUE #( id = cl_cmis_property_ids=>name           values = VALUE #( ( string_value = 'ROWLandApp' ) ) ) TO lt_properties.

        lo_cmis_client->create_folder(
          EXPORTING iv_repository_id = ls_repository-id
                    it_properties    = lt_properties
                    iv_folder_id     = ls_repository-root_folder_id
          IMPORTING es_object        = ls_l1_obj ).

        lv_l1_id = VALUE #( ls_l1_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).

    ENDTRY.

    " =====================================================================
    " TIER 2: ROW Request Number (Dynamic Parent Folder)
    " =====================================================================
    DATA(lv_l2_path) = |/ROWLandApp/{ ls_first_item-requestid }|.
    DATA lv_l2_id TYPE string.

    TRY.
        lo_cmis_client->get_object_by_path(
          EXPORTING iv_repository_id = ls_repository-id
                    iv_path          = lv_l2_path
          IMPORTING es_object        = DATA(ls_l2_obj) ).
        lv_l2_id = VALUE #( ls_l2_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).

      CATCH cx_cmis_object_not_found.
        CLEAR lt_properties.
        APPEND VALUE #( id = cl_cmis_property_ids=>object_type_id values = VALUE #( ( string_value = cl_cmis_constants=>base_type_id-cmis_folder ) ) ) TO lt_properties.
        APPEND VALUE #( id = cl_cmis_property_ids=>name           values = VALUE #( ( string_value = ls_first_item-requestid ) ) ) TO lt_properties.

        lo_cmis_client->create_folder(
          EXPORTING iv_repository_id = ls_repository-id
                    it_properties    = lt_properties
                    iv_folder_id     = lv_l1_id
          IMPORTING es_object        = ls_l2_obj ).
        lv_l2_id = VALUE #( ls_l2_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).
    ENDTRY.

    IF lv_l2_id IS INITIAL.
      RETURN.
    ENDIF.

    " =====================================================================
    " TIER 3 & UPLOAD: Process all attachments in the BgPF queue
    " =====================================================================
    LOOP AT mt_context_data ASSIGNING FIELD-SYMBOL(<ls_ctx>).
      TRY.
          DATA(lv_target_folder_id) = lv_l2_id.
          DATA lv_subfolder_name TYPE string.
          CLEAR lv_subfolder_name.

          IF <ls_ctx>-entity_type = 'SV'.
            lv_subfolder_name = 'SiteVisit'.
          ELSEIF <ls_ctx>-entity_type = 'DIGI'.
            lv_subfolder_name = 'DigitalSign'.
          ELSEIF <ls_ctx>-entity_type = 'LC'.
            lv_subfolder_name = 'LandClass'.
          ENDIF.

          IF lv_subfolder_name IS NOT INITIAL.
            DATA(lv_l3_path) = |/ROWLandApp/{ ls_first_item-requestid }/{ lv_subfolder_name }|.
            TRY.
                lo_cmis_client->get_object_by_path(
                  EXPORTING iv_repository_id = ls_repository-id
                            iv_path          = lv_l3_path
                  IMPORTING es_object        = DATA(ls_l3_obj) ).

                lv_target_folder_id = VALUE #( ls_l3_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).

              CATCH cx_cmis_object_not_found.
                CLEAR lt_properties.
                APPEND VALUE #( id = cl_cmis_property_ids=>object_type_id values = VALUE #( ( string_value = cl_cmis_constants=>base_type_id-cmis_folder ) ) ) TO lt_properties.
                APPEND VALUE #( id = cl_cmis_property_ids=>name           values = VALUE #( ( string_value = lv_subfolder_name ) ) ) TO lt_properties.

                lo_cmis_client->create_folder(
                  EXPORTING iv_repository_id = ls_repository-id
                            it_properties    = lt_properties
                            iv_folder_id     = lv_l2_id
                  IMPORTING es_object        = ls_l3_obj ).
                lv_target_folder_id = VALUE #( ls_l3_obj-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).
            ENDTRY.
          ENDIF.

          CLEAR: lt_properties, ls_content.
          APPEND VALUE #( id = cl_cmis_property_ids=>object_type_id values = VALUE #( ( string_value = cl_cmis_constants=>base_type_id-cmis_document ) ) ) TO lt_properties.
          APPEND VALUE #( id = cl_cmis_property_ids=>name           values = VALUE #( ( string_value = <ls_ctx>-filename ) ) ) TO lt_properties.

          ls_content-filename  = <ls_ctx>-filename.
          ls_content-mime_type = <ls_ctx>-mimetype.
          ls_content-stream    = <ls_ctx>-content.

          lo_cmis_client->create_document(
            EXPORTING iv_repository_id = ls_repository-id
                      it_properties    = lt_properties
                      is_content       = ls_content
                      iv_folder_id     = lv_target_folder_id
            IMPORTING es_object        = DATA(ls_new_doc) ).

          <ls_ctx>-documentid = VALUE #( ls_new_doc-properties-properties[ id = cl_cmis_property_ids=>object_id ]-value[ 1 ]-string_value OPTIONAL ).

          IF <ls_ctx>-documentid IS NOT INITIAL.
            CASE <ls_ctx>-entity_type.
              WHEN 'REQ'.
                MODIFY ENTITIES OF zrefx_i_row_request
                  ENTITY ReqAttachment
                    EXECUTE updateDmsId
                    FROM VALUE #( ( RequestId    = <ls_ctx>-requestid
                                    AttachmentId = <ls_ctx>-attachmentid
                                    %param       = VALUE #( documentid = <ls_ctx>-documentid ) ) )
                  REPORTED DATA(lt_reported_req)
                  FAILED DATA(lt_failed_req).
              WHEN 'SV'.
                MODIFY ENTITIES OF zrefx_i_row_request
                  ENTITY SiteVisitAttachment
                    EXECUTE updateSvDmsId
                    FROM VALUE #( ( RequestId             = <ls_ctx>-requestid
                                    SiteId                = <ls_ctx>-siteid
                                    SiteVisitAttachmentId = <ls_ctx>-attachmentid
                                    %param                = VALUE #( documentid = <ls_ctx>-documentid ) ) )
                  REPORTED DATA(lt_reported_sv)
                  FAILED DATA(lt_failed_sv).
              WHEN 'DIGI'.
                " Now correctly maps the DigisignId grandchild key
                MODIFY ENTITIES OF zrefx_i_row_request
                  ENTITY DigiSignAttachment
                    EXECUTE updateDigiDmsId
                    FROM VALUE #( ( RequestId           = <ls_ctx>-requestid
                                    DigisignId          = <ls_ctx>-digisignid
                                    DigitalAttachmentId = <ls_ctx>-attachmentid
                                    %param              = VALUE #( documentid = <ls_ctx>-documentid ) ) )
                  REPORTED DATA(lt_reported_digi)
                  FAILED DATA(lt_failed_digi).
              WHEN 'LC'.
                " Maps all 4 keys back to the Great-Grandchild LC Attachment
                MODIFY ENTITIES OF zrefx_i_row_request
                  ENTITY LandClassAttachment
                    EXECUTE updateLcDmsId
                    FROM VALUE #( ( RequestId            = <ls_ctx>-requestid
                                    DigisignId           = <ls_ctx>-digisignid
                                    LandClassificationId = <ls_ctx>-landclassificationid
                                    LcAttachmentId       = <ls_ctx>-attachmentid
                                    %param               = VALUE #( documentid = <ls_ctx>-documentid ) ) )
                  REPORTED DATA(lt_reported_lc)
                  FAILED DATA(lt_failed_lc).
            ENDCASE.
          ENDIF.

        CATCH cx_cmis_root.
          CONTINUE.
      ENDTRY.

    ENDLOOP.


  ENDMETHOD.

  METHOD set_context_data.
    mt_context_data = it_context.
  ENDMETHOD.

ENDCLASS.
