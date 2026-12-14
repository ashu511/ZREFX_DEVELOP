CLASS lhc_landreqitems DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_features FOR GLOBAL FEATURES
      REQUEST requested_features FOR LandReqItems RESULT result.

ENDCLASS.

CLASS lhc_landreqitems IMPLEMENTATION.

  METHOD get_global_features.

    " Disable manual UI creation/editing for child tables
    result-%delete = if_abap_behv=>fc-o-disabled.
    result-%update = if_abap_behv=>fc-o-disabled.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_complaintsitems DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_features FOR GLOBAL FEATURES
      IMPORTING REQUEST requested_features FOR ComplaintsItems RESULT result.

ENDCLASS.

CLASS lhc_complaintsitems IMPLEMENTATION.

  METHOD get_global_features.

    " Disable manual UI creation for child tables
    result-%delete = if_abap_behv=>fc-o-disabled.
    result-%update = if_abap_behv=>fc-o-disabled.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_claimsitems DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_features FOR GLOBAL FEATURES
      IMPORTING REQUEST requested_features FOR ClaimsItems RESULT result.

ENDCLASS.

CLASS lhc_claimsitems IMPLEMENTATION.

  METHOD get_global_features.

    " Disable manual UI creation for child tables
    result-%delete = if_abap_behv=>fc-o-disabled.
    result-%update = if_abap_behv=>fc-o-disabled.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_Migration DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Migration RESULT result.

    METHODS parseExcel FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Migration~parseExcel.

    METHODS parse_excel_date
      IMPORTING iv_value       TYPE string
      RETURNING VALUE(rv_date) TYPE d.

    METHODS parse_excel_int4
      IMPORTING iv_value      TYPE string
      RETURNING VALUE(rv_int) TYPE int4.

    METHODS parse_excel_dec
      IMPORTING iv_value      TYPE string
      RETURNING VALUE(rv_dec) TYPE decfloat34.

    METHODS executeMigration FOR DETERMINE ON SAVE
      IMPORTING keys FOR Migration~executeMigration.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Migration RESULT result.

ENDCLASS.

CLASS lhc_Migration IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD parseExcel.

    " ==========================================================================
    " TYPE DEFINITIONS (Used for BOTH Template Generation and File Reading)
    " ==========================================================================
    TYPES: BEGIN OF ty_comp_excel,
             complaint_id        TYPE string,
             createddate         TYPE string,
             vendorid            TYPE string,
             vendorcompanyname   TYPE string,
             contactpersonname   TYPE string,
             contactmobile       TYPE string,
             contactemail        TYPE string,
             legalflag           TYPE string,
             complaintcategory   TYPE string,
             sourcechannel       TYPE string,
             complainttype       TYPE string,
             urgency             TYPE string,
             referencetype       TYPE string,
             referenceid         TYPE string,
             landid              TYPE string,
             titledeedno         TYPE string,
             projectid           TYPE string,
             claimreferenceno    TYPE string,
             region              TYPE string,
             detaileddescription TYPE string,
             financialimpact     TYPE string,
           END OF ty_comp_excel.

    TYPES: BEGIN OF ty_clm_excel,
             claim_id             TYPE string,
             createddate          TYPE string,
             vendorid             TYPE string,
             contactpersonname    TYPE string,
             vendorregistrationno TYPE string,
             contactemail         TYPE string,
             claimcategory        TYPE string,
             sourcechannel        TYPE string,
             claimtype            TYPE string,
             urgency              TYPE string,
             referencetype        TYPE string,
             referenceid          TYPE string,
             leasenumber          TYPE string,
             projectid            TYPE string,
             projectname          TYPE string,
             claimreferenceno     TYPE string,
             region               TYPE string,
             city                 TYPE string,
             claimsubject         TYPE string,
             incidentdate         TYPE string,
             requestedpaymentdate TYPE string,
             detaileddescription  TYPE string,
             claimamount          TYPE string,
           END OF ty_clm_excel.

    TYPES: BEGIN OF ty_lreq_excel,
             request_id               TYPE string,
             requestdate              TYPE string,
             requestdescription       TYPE string,
             requestpurpose           TYPE string,
             businessjustification    TYPE string,
             priority                 TYPE string,
             sourcesubsidiary         TYPE string,
             sourcedepartment         TYPE string,
             requestor                TYPE string,
             initiatedbyrole          TYPE string,
             previousrequestno        TYPE string,
             companycode              TYPE string,
             businessarea             TYPE string,
             profitcenter             TYPE string,
             costcenter               TYPE string,
             projectname              TYPE string,
             projectname_a            TYPE string,
             wbsprojectno             TYPE string,
             stagegateprojectno       TYPE string,
             externalprojectaccountno TYPE string,
             projectbudgetyear        TYPE string,
             projectapprovalyear      TYPE string,
             projectcostsar           TYPE string,
             projectstartdate         TYPE string,
             projectenddate           TYPE string,
             hijristartdate           TYPE string,
             hijrienddate             TYPE string,
             plancompletiondate       TYPE string,
             actualcompletiondate     TYPE string,
             stationtype              TYPE string,
             voltagekv                TYPE string,
             capacitymva              TYPE string,
             cablelengthkm            TYPE string,
             facilitytype             TYPE string,
             landcategory             TYPE string,
             widthmrequested          TYPE string,
             lengthmrequested         TYPE string,
             areasqmrequested         TYPE string,
             gislocationlink          TYPE string,
             gisprojectid             TYPE string,
             requestorcomments        TYPE string,
             additionalcomments       TYPE string,
             department               TYPE string,
           END OF ty_lreq_excel.

    READ ENTITIES OF zrefx_i_migration IN LOCAL MODE
    ENTITY Migration ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_headers).

    LOOP AT lt_headers INTO DATA(ls_header).

      " A. CALCULATE FLAGS & PREPARE STATUS
      DATA(lv_hide_comp) = COND abap_boolean( WHEN ls_header-TargetObject = '01' THEN abap_false ELSE abap_true ).
      DATA(lv_hide_clm)  = COND abap_boolean( WHEN ls_header-TargetObject = '02' THEN abap_false ELSE abap_true ).
      DATA(lv_hide_lreq) = COND abap_boolean( WHEN ls_header-TargetObject = '03' THEN abap_false ELSE abap_true ).
      DATA(lv_status)    = ls_header-Status.

      " ==============================================================================
      " TEMPLATE GENERATION (Generates the empty Excel file based on dropdown)
      " ==============================================================================
      DATA lv_template_content TYPE xstring.
      DATA lv_template_name    TYPE string.
      DATA lv_template_mime    TYPE string VALUE 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'.

      IF ls_header-TargetObject IS NOT INITIAL.
        DATA(lo_write_access) = xco_cp_xlsx=>document->empty( )->write_access( ).
        DATA(lo_worksheet_temp) = lo_write_access->get_workbook( )->worksheet->at_position( 1 ).

        IF ls_header-TargetObject = '01'. " Complaints
          " Pass an internal table of STRUCTURES to prevent MOVE_CAST_ERROR dump
          DATA lt_comp_header TYPE STANDARD TABLE OF ty_comp_excel.
          APPEND VALUE #(
             complaint_id        = 'COMPLAINT_ID'
             createddate         = 'CREATEDDATE'
             vendorid            = 'VENDORID'
             vendorcompanyname   = 'VENDORCOMPANYNAME'
             contactpersonname   = 'CONTACTPERSONNAME'
             contactmobile       = 'CONTACTMOBILE'
             contactemail        = 'CONTACTEMAIL'
             legalflag           = 'LEGALFLAG'
             complaintcategory   = 'COMPLAINTCATEGORY'
             sourcechannel       = 'SOURCECHANNEL'
             complainttype       = 'COMPLAINTTYPE'
             urgency             = 'URGENCY'
             referencetype       = 'REFERENCETYPE'
             referenceid         = 'REFERENCEID'
             landid              = 'LANDID'
             titledeedno         = 'TITLEDEEDNO'
             projectid           = 'PROJECTID'
             claimreferenceno    = 'CLAIMREFERENCENO'
             region              = 'REGION'
             detaileddescription = 'DETAILEDDESCRIPTION'
             financialimpact     = 'FINANCIALIMPACT'
          ) TO lt_comp_header.

          lv_template_name = 'Complaints_Template.xlsx'.

          lo_worksheet_temp->select( xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
            )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
            )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 1 ) )->get_pattern( )
          )->row_stream( )->operation->write_from( REF #( lt_comp_header ) )->execute( ).

        ELSEIF ls_header-TargetObject = '02'. " Claims
          DATA lt_clm_header TYPE STANDARD TABLE OF ty_clm_excel.
          APPEND VALUE #(
             claim_id             = 'CLAIM_ID'
             createddate          = 'CREATEDDATE'
             vendorid             = 'VENDORID'
             contactpersonname    = 'CONTACTPERSONNAME'
             vendorregistrationno = 'VENDORREGISTRATIONNO'
             contactemail         = 'CONTACTEMAIL'
             claimcategory        = 'CLAIMCATEGORY'
             sourcechannel        = 'SOURCECHANNEL'
             claimtype            = 'CLAIMTYPE'
             urgency              = 'URGENCY'
             referencetype        = 'REFERENCETYPE'
             referenceid          = 'REFERENCEID'
             leasenumber          = 'LEASENUMBER'
             projectid            = 'PROJECTID'
             projectname          = 'PROJECTNAME'
             claimreferenceno     = 'CLAIMREFERENCENO'
             region               = 'REGION'
             city                 = 'CITY'
             claimsubject         = 'CLAIMSUBJECT'
             incidentdate         = 'INCIDENTDATE'
             requestedpaymentdate = 'REQUESTEDPAYMENTDATE'
             detaileddescription  = 'DETAILEDDESCRIPTION'
             claimamount          = 'CLAIMAMOUNT'
          ) TO lt_clm_header.

          lv_template_name = 'Claims_Template.xlsx'.

          lo_worksheet_temp->select( xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
            )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
            )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 1 ) )->get_pattern( )
          )->row_stream( )->operation->write_from( REF #( lt_clm_header ) )->execute( ).

        ELSEIF ls_header-TargetObject = '03'. " SE Own Land
          DATA lt_lreq_header TYPE STANDARD TABLE OF ty_lreq_excel.
          CLEAR lt_lreq_header.
          APPEND VALUE #(
             request_id               = 'REQUEST_ID'
             requestdate              = 'REQUESTDATE'
             requestdescription       = 'REQUESTDESCRIPTION'
             requestpurpose           = 'REQUESTPURPOSE'
             businessjustification    = 'BUSINESSJUSTIFICATION'
             priority                 = 'PRIORITY'
             sourcesubsidiary         = 'SOURCESUBSIDIARY'
             sourcedepartment         = 'SOURCEDEPARTMENT'
             requestor                = 'REQUESTOR'
             initiatedbyrole          = 'INITIATEDBYROLE'
             previousrequestno        = 'PREVIOUSREQUESTNO'
             companycode              = 'COMPANYCODE'
             businessarea             = 'BUSINESSAREA'
             profitcenter             = 'PROFITCENTER'
             costcenter               = 'COSTCENTER'
             projectname              = 'PROJECTNAME'
             projectname_a            = 'PROJECTNAME_A'
             wbsprojectno             = 'WBSPROJECTNO'
             stagegateprojectno       = 'STAGEGATEPROJECTNO'
             externalprojectaccountno = 'EXTERNALPROJECTACCOUNTNO'
             projectbudgetyear        = 'PROJECTBUDGETYEAR'
             projectapprovalyear      = 'PROJECTAPPROVALYEAR'
             projectcostsar           = 'PROJECTCOSTSAR'
             projectstartdate         = 'PROJECTSTARTDATE'
             projectenddate           = 'PROJECTENDDATE'
             hijristartdate           = 'HIJRISTARTDATE'
             hijrienddate             = 'HIJRIENDDATE'
             plancompletiondate       = 'PLANCOMPLETIONDATE'
             actualcompletiondate     = 'ACTUALCOMPLETIONDATE'
             stationtype              = 'STATIONTYPE'
             voltagekv                = 'VOLTAGEKV'
             capacitymva              = 'CAPACITYMVA'
             cablelengthkm            = 'CABLELENGTHKM'
             facilitytype             = 'FACILITYTYPE'
             landcategory             = 'LANDCATEGORY'
             widthmrequested          = 'WIDTHMREQUESTED'
             lengthmrequested         = 'LENGTHMREQUESTED'
             areasqmrequested         = 'AREASQMREQUESTED'
             gislocationlink          = 'GISLOCATIONLINK'
             gisprojectid             = 'GISPROJECTID'
             requestorcomments        = 'REQUESTORCOMMENTS'
             additionalcomments       = 'ADDITIONALCOMMENTS'
             department               = 'DEPARTMENT'
          ) TO lt_lreq_header.

          lv_template_name = 'SE_Own_Land_Template.xlsx'.

          lo_worksheet_temp->select( xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
            )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
            )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 1 ) )->get_pattern( )
          )->row_stream( )->operation->write_from( REF #( lt_lreq_header ) )->execute( ).

        ENDIF.

        lv_template_content = lo_write_access->get_file_content( ).

      ENDIF.

      " B. PRE-CLEANUP: Empty existing preview items
      READ ENTITIES OF zrefx_i_migration IN LOCAL MODE
        ENTITY Migration BY \_ComplaintsItems ALL FIELDS WITH VALUE #( ( %tky = ls_header-%tky ) ) RESULT DATA(lt_old_comp)
        ENTITY Migration BY \_ClaimsItems ALL FIELDS WITH VALUE #( ( %tky = ls_header-%tky ) ) RESULT DATA(lt_old_clm)
        ENTITY Migration BY \_LandReqItems ALL FIELDS WITH VALUE #( ( %tky = ls_header-%tky ) ) RESULT DATA(lt_old_lreq)..

      IF lt_old_comp IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
          ENTITY ComplaintsItems DELETE FROM VALUE #( FOR comp IN lt_old_comp ( %tky = comp-%tky ) ).
      ENDIF.

      IF lt_old_clm IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
          ENTITY ClaimsItems DELETE FROM VALUE #( FOR clm IN lt_old_clm ( %tky = clm-%tky ) ).
      ENDIF.

      IF lt_old_lreq IS NOT INITIAL.
        MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
          ENTITY LandReqItems DELETE FROM VALUE #( FOR lreq IN lt_old_lreq ( %tky = lreq-%tky ) ).
      ENDIF.

      " C. GUARD CLAUSES: Single COMBINED Modify!
      IF ls_header-TargetObject IS INITIAL.
        lv_status = 'Select a Target Application first.'.
        CLEAR: lv_template_content, lv_template_name, lv_template_mime.
        IF ls_header-Status <> lv_status OR ls_header-FileContent IS NOT INITIAL.
          MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                    ENTITY Migration UPDATE FIELDS ( HideComplaints HideClaims HideLandReq Status StatusCriticality FileContent FileName MimeType TemplateContent TemplateName TemplateMime )
                    WITH VALUE #( ( %tky              = ls_header-%tky
                                    HideComplaints    = lv_hide_comp
                                    HideClaims        = lv_hide_clm
                                    HideLandReq       = lv_hide_lreq
                                    Status            = lv_status
                                    StatusCriticality = 1 " Red
                                    FileContent       = VALUE #( )
                                    FileName          = ''
                                    MimeType          = ''
                                    TemplateContent   = lv_template_content
                                    TemplateName      = lv_template_name
                                    TemplateMime      = lv_template_mime ) ).
        ENDIF.
        CONTINUE.
      ENDIF.

      "EXCEL FILE UPLOAD MESSAGE
      IF ls_header-FileContent IS INITIAL.
        "Do not overwrite the success message OR the file extension error!
        IF ls_header-Status <> 'Migrated Successfully' AND ls_header-Status NS 'Error'.
          lv_status = 'Waiting for Excel file upload'.
          IF ls_header-Status <> lv_status OR ls_header-TemplateName <> lv_template_name.
            MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                      ENTITY Migration UPDATE FIELDS ( HideComplaints HideClaims HideLandReq Status StatusCriticality TemplateContent TemplateName TemplateMime )
                      WITH VALUE #( ( %tky            = ls_header-%tky
                                      HideComplaints  = lv_hide_comp
                                      HideClaims      = lv_hide_clm
                                      HideLandReq     = lv_hide_lreq
                                      Status          = lv_status
                                      StatusCriticality = 2 " Yellow/Orange
                                      TemplateContent = lv_template_content
                                      TemplateName    = lv_template_name
                                      TemplateMime    = lv_template_mime ) ).
          ENDIF.
        ENDIF.
        CONTINUE.
      ENDIF.

      " FILE EXTENSION VALIDATION
      DATA(lv_filename_lower) = to_lower( ls_header-FileName ).
      IF lv_filename_lower IS INITIAL OR lv_filename_lower NS '.xlsx'.
        lv_status = 'Error: Only .xlsx files are supported.'.
        IF ls_header-Status <> lv_status OR ls_header-FileContent IS NOT INITIAL.
          MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
            ENTITY Migration UPDATE FIELDS ( Status StatusCriticality FileContent FileName MimeType )
            WITH VALUE #( ( %tky        = ls_header-%tky
                            Status      = lv_status
                            StatusCriticality = 1 " Red
                            FileContent = VALUE #( ) " Wipe the bad file
                            FileName    = ''
                            MimeType    = '' ) ).
        ENDIF.
        CONTINUE.
      ENDIF.

      " D. PARSE FILE
      DATA(lv_parsing_error) = abap_false.
      DATA(lv_error_message) = |Error: Failed to parse Excel sheet.|.

      TRY.
          DATA(lo_document) = xco_cp_xlsx=>document->for_file_content( ls_header-FileContent ).
          DATA(lo_worksheet) = lo_document->read_access( )->get_workbook( )->worksheet->at_position( 1 ).

          " Pattern for Data (Row 2 to end)
          DATA(lo_pattern) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
            )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
            )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 2 )
            )->get_pattern( ).

          " Pattern for Header Validation (Row 1 ONLY)
          DATA(lo_pattern_header) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
            )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )
            )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 1 )
            )->to_row( xco_cp_xlsx=>coordinate->for_numeric_value( 1 ) )->get_pattern( ).

          CASE ls_header-TargetObject.
            WHEN '01'. " Complaints
              " 1. HEADER VALIDATION
              DATA lt_check_comp TYPE STANDARD TABLE OF ty_comp_excel.

              lo_worksheet->select( lo_pattern_header )->row_stream( )->operation->write_to( REF #( lt_check_comp ) )->execute( ).

              IF lt_check_comp IS INITIAL OR lt_check_comp[ 1 ]-complaint_id <> 'COMPLAINT_ID'.
                lv_parsing_error = abap_true.
                lv_error_message = 'Invalid File: Please upload the Complaints template.'.
              ELSE.
                " 2. HEADERS VALID -> Parse Data
                DATA lt_comp_excel TYPE STANDARD TABLE OF ty_comp_excel.

                lo_worksheet->select( lo_pattern )->row_stream( )->operation->write_to( REF #( lt_comp_excel ) )->execute( ).

                DATA lt_create_comp TYPE TABLE FOR CREATE zrefx_i_migration\_ComplaintsItems.
                APPEND VALUE #(
                  %tky = ls_header-%tky
                  %target = VALUE #( FOR ls_c IN lt_comp_excel INDEX INTO i (
                      %cid                = |COMP_{ i }|
                      %is_draft           = if_abap_behv=>mk-on
                      Status              = '06' " Closed
                      Createddate         = ls_c-createddate
                      Vendorid            = ls_c-vendorid
                      Vendorcompanyname   = ls_c-vendorcompanyname
                      Contactpersonname   = ls_c-contactpersonname
                      Contactmobile       = ls_c-contactmobile
                      Contactemail        = ls_c-contactemail
                      Legalflag           = COND #( WHEN ls_c-legalflag = 'X' OR ls_c-legalflag = 'Y' THEN abap_true ELSE abap_false )
                      Complaintcategory   = ls_c-complaintcategory
                      Sourcechannel       = ls_c-sourcechannel
                      Complainttype       = ls_c-complainttype
                      Urgency             = ls_c-urgency
                      Referencetype       = ls_c-referencetype
                      Referenceid         = ls_c-referenceid
                      Landid              = ls_c-landid
                      Titledeedno         = ls_c-titledeedno
                      Projectid           = ls_c-projectid
                      Claimreferenceno    = ls_c-claimreferenceno
                      Region              = ls_c-region
                      Detaileddescription = ls_c-detaileddescription
                      Financialimpact     = ls_c-financialimpact
                  ) )
                ) TO lt_create_comp.

                MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                  ENTITY Migration CREATE BY \_ComplaintsItems FIELDS (
                    Status Createddate Vendorid Vendorcompanyname Contactpersonname Contactmobile
                    Contactemail Legalflag Complaintcategory Sourcechannel Complainttype Urgency Referencetype
                    Referenceid Landid Titledeedno Projectid Claimreferenceno Region Detaileddescription Financialimpact
                  ) WITH lt_create_comp.

                DATA(lv_rows) = lines( lt_comp_excel ).

              ENDIF.

            WHEN '02'. " Claims
              " 1. HEADER VALIDATION
              DATA lt_check_clm TYPE STANDARD TABLE OF ty_clm_excel.
              lo_worksheet->select( lo_pattern_header )->row_stream( )->operation->write_to( REF #( lt_check_clm ) )->execute( ).

              IF lt_check_clm IS INITIAL OR lt_check_clm[ 1 ]-claim_id <> 'CLAIM_ID'.
                lv_parsing_error = abap_true.
                lv_error_message = 'Invalid File: Please upload the Claims template.'.
              ELSE.
                " 2. HEADERS VALID -> Parse Data
                DATA lt_clm_excel TYPE STANDARD TABLE OF ty_clm_excel.
                lo_worksheet->select( lo_pattern )->row_stream( )->operation->write_to( REF #( lt_clm_excel ) )->execute( ).

                DATA lt_create_clm TYPE TABLE FOR CREATE zrefx_i_migration\_ClaimsItems.
                APPEND VALUE #(
                  %tky = ls_header-%tky
                  %target = VALUE #( FOR ls_l IN lt_clm_excel INDEX INTO j (
                      %cid                 = |CLM_{ j }|
                      %is_draft            = if_abap_behv=>mk-on
                      Status               = '06' " Closed
                      Createddate          = ls_l-createddate
                      Vendorid             = ls_l-vendorid
                      Contactpersonname    = ls_l-contactpersonname
                      Vendorregistrationno = ls_l-vendorregistrationno
                      Contactemail         = ls_l-contactemail
                      Claimcategory        = ls_l-claimcategory
                      Sourcechannel        = ls_l-sourcechannel
                      Claimtype            = ls_l-claimtype
                      Urgency              = ls_l-urgency
                      Referencetype        = ls_l-referencetype
                      Referenceid          = ls_l-referenceid
                      Leasenumber          = ls_l-leasenumber
                      Projectid            = ls_l-projectid
                      Projectname          = ls_l-projectname
                      Claimreferenceno     = ls_l-claimreferenceno
                      Region               = ls_l-region
                      City                 = ls_l-city
                      Claimsubject         = ls_l-claimsubject
                      Incidentdate         = ls_l-incidentdate
                      Requestedpaymentdate = ls_l-requestedpaymentdate
                      Detaileddescription  = ls_l-detaileddescription
                      Claimamount          = ls_l-claimamount
                  ) )
                ) TO lt_create_clm.

                MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                  ENTITY Migration CREATE BY \_ClaimsItems FIELDS (
                    Status Createddate Vendorid Contactpersonname Vendorregistrationno Contactemail
                    Claimcategory Sourcechannel Claimtype Urgency Referencetype Referenceid Leasenumber
                    Projectid Projectname Claimreferenceno Region City Claimsubject Incidentdate
                    Requestedpaymentdate Detaileddescription Claimamount
                  ) WITH lt_create_clm.

                lv_rows = lines( lt_clm_excel ).
              ENDIF.

            WHEN '03'. " SE Own Land
              " 1. HEADER VALIDATION
              DATA lt_check_lreq TYPE STANDARD TABLE OF ty_lreq_excel.
              CLEAR lt_check_lreq.
              lo_worksheet->select( lo_pattern_header )->row_stream( )->operation->write_to( REF #( lt_check_lreq ) )->execute( ).

              IF lt_check_lreq IS INITIAL OR to_upper( condense( lt_check_lreq[ 1 ]-request_id ) ) <> 'REQUEST_ID'.
                lv_parsing_error = abap_true.
                lv_error_message = 'Invalid File: Please upload the SE Own Land template.'.
              ELSE.
                " 2. HEADERS VALID -> Parse Data
                DATA lt_lreq_excel TYPE STANDARD TABLE OF ty_lreq_excel.
                CLEAR lt_lreq_excel.
                lo_worksheet->select( lo_pattern )->row_stream( )->operation->write_to( REF #( lt_lreq_excel ) )->execute( ).

                " Remove completely blank trailing rows
                DELETE lt_lreq_excel WHERE table_line IS INITIAL.

                DATA lt_create_lreq TYPE TABLE FOR CREATE zrefx_i_migration\_LandReqItems.
                CLEAR lt_create_lreq.

                APPEND VALUE #(
                  %tky    = ls_header-%tky
                  %target = VALUE #( FOR ls_lr IN lt_lreq_excel INDEX INTO k (
                      %cid                     = |LREQ_{ k }|
                      %is_draft                = if_abap_behv=>mk-on
                      RequestId                = ls_lr-request_id
                      Requestdate              = parse_excel_date( ls_lr-requestdate )
                      Requesttype              = 'SEC-01A'
                      Statuscode               = 'COMPLETED'
                      Status                   = 'Completed'
                      Requestdescription       = ls_lr-requestdescription
                      Requestpurpose           = ls_lr-requestpurpose
                      Businessjustification    = ls_lr-businessjustification
                      Priority                 = ls_lr-priority
                      Sourcesubsidiary         = ls_lr-sourcesubsidiary
                      Sourcedepartment         = ls_lr-sourcedepartment
                      Requestor                = ls_lr-requestor
                      Initiatedbyrole          = ls_lr-initiatedbyrole
                      Previousrequestno        = ls_lr-previousrequestno
                      Companycode              = ls_lr-companycode
                      Businessarea             = ls_lr-businessarea
                      Profitcenter             = ls_lr-profitcenter
                      Costcenter               = ls_lr-costcenter
                      Projectname              = ls_lr-projectname
                      Projectname_A            = ls_lr-projectname_a
                      Wbsprojectno             = ls_lr-wbsprojectno
                      Stagegateprojectno       = ls_lr-stagegateprojectno
                      Externalprojectaccountno = ls_lr-externalprojectaccountno
                      Projectbudgetyear        = ls_lr-projectbudgetyear
                      Projectapprovalyear      = parse_excel_int4( ls_lr-projectapprovalyear )
                      Projectcostsar           = parse_excel_dec( ls_lr-projectcostsar )
                      Projectstartdate         = parse_excel_date( ls_lr-projectstartdate )
                      Projectenddate           = parse_excel_date( ls_lr-projectenddate )
                      Hijristartdate           = ls_lr-hijristartdate
                      Hijrienddate             = ls_lr-hijrienddate
                      Plancompletiondate       = parse_excel_date( ls_lr-plancompletiondate )
                      Actualcompletiondate     = parse_excel_date( ls_lr-actualcompletiondate )
                      Stationtype              = ls_lr-stationtype
                      Voltagekv                = parse_excel_dec( ls_lr-voltagekv )
                      Capacitymva              = parse_excel_dec( ls_lr-capacitymva )
                      Cablelengthkm            = parse_excel_dec( ls_lr-cablelengthkm )
                      Facilitytype             = ls_lr-facilitytype
                      Landcategory             = ls_lr-landcategory
                      Widthmrequested          = parse_excel_dec( ls_lr-widthmrequested )
                      Lengthmrequested         = parse_excel_dec( ls_lr-lengthmrequested )
                      Areasqmrequested         = parse_excel_dec( ls_lr-areasqmrequested )
                      Gislocationlink          = ls_lr-gislocationlink
                      Gisprojectid             = ls_lr-gisprojectid
                      Requestorcomments        = ls_lr-requestorcomments
                      Additionalcomments       = ls_lr-additionalcomments
                      Department               = ls_lr-department
                  ) )
                ) TO lt_create_lreq.

                IF lt_lreq_excel IS NOT INITIAL.
                  MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                    ENTITY Migration CREATE BY \_LandReqItems FIELDS (
                      RequestId Requestdate Requesttype Statuscode Status
                      Requestdescription Requestpurpose Businessjustification Priority
                      Sourcesubsidiary Sourcedepartment Requestor Initiatedbyrole
                      Previousrequestno Companycode Businessarea Profitcenter Costcenter
                      Projectname Projectname_A Wbsprojectno Stagegateprojectno
                      Externalprojectaccountno Projectbudgetyear Projectapprovalyear
                      Projectcostsar Projectstartdate Projectenddate Hijristartdate
                      Hijrienddate Plancompletiondate Actualcompletiondate Stationtype
                      Voltagekv Capacitymva Cablelengthkm Facilitytype Landcategory
                      Widthmrequested Lengthmrequested Areasqmrequested Gislocationlink
                      Gisprojectid Requestorcomments Additionalcomments Department
                    ) WITH lt_create_lreq.
                ENDIF.

                lv_rows = lines( lt_lreq_excel ).
              ENDIF.
          ENDCASE.

          IF lv_parsing_error = abap_true.
            " Single COMBINED Modify for ERROR!
            MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
              ENTITY Migration UPDATE FIELDS ( HideComplaints HideClaims HideLandReq Status StatusCriticality TemplateContent TemplateName TemplateMime )
              WITH VALUE #( ( %tky            = ls_header-%tky
                              HideComplaints  = lv_hide_comp
                              HideClaims      = lv_hide_clm
                              HideLandReq     = lv_hide_lreq
                              Status          = lv_error_message  " <-- Uses the specific validation error
                              StatusCriticality = 1 " Red
                              TemplateContent = lv_template_content
                              TemplateName    = lv_template_name
                              TemplateMime    = lv_template_mime ) ).
          ELSE.
            " Single COMBINED Modify for SUCCESS!
            lv_status = |Data Staged: { lv_rows } rows parsed. Review below.|.
            MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
              ENTITY Migration UPDATE FIELDS ( HideComplaints HideClaims HideLandReq Status StatusCriticality TemplateContent TemplateName TemplateMime )
              WITH VALUE #( ( %tky            = ls_header-%tky
                              HideComplaints  = lv_hide_comp
                              HideClaims      = lv_hide_clm
                              HideLandReq     = lv_hide_lreq
                              Status          = lv_status
                              StatusCriticality = 2 " Yellow/Orange
                              TemplateContent = lv_template_content
                              TemplateName    = lv_template_name
                              TemplateMime    = lv_template_mime ) ).
          ENDIF.

        CATCH cx_root INTO DATA(lx_root).
          " Single COMBINED Modify for error!
          MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                      ENTITY Migration UPDATE FIELDS ( HideComplaints HideClaims HideLandReq Status StatusCriticality TemplateContent TemplateName TemplateMime )
                      WITH VALUE #( ( %tky            = ls_header-%tky
                                      HideComplaints  = lv_hide_comp
                                      HideClaims      = lv_hide_clm
                                      HideLandReq     = lv_hide_lreq
                                      Status          = 'Error: Failed to parse Excel sheet.'
                                      StatusCriticality = 1 " Red
                                      TemplateContent = lv_template_content
                                      TemplateName    = lv_template_name
                                      TemplateMime    = lv_template_mime ) ).

      ENDTRY.

    ENDLOOP.

  ENDMETHOD.

  METHOD parse_excel_date.
    DATA(lv_val) = condense( iv_value ).
    IF lv_val IS INITIAL.
      RETURN.
    ENDIF.

    " Case 1: YYYY-MM-DD (or YYYY/MM/DD or YYYY.MM.DD)
    IF strlen( lv_val ) = 10 AND ( lv_val+4(1) = '-' OR lv_val+4(1) = '/' OR lv_val+4(1) = '.' ).
      DATA(lv_compact) = |{ lv_val+0(4) }{ lv_val+5(2) }{ lv_val+8(2) }|.
      IF lv_compact CO '0123456789'.
        rv_date = lv_compact.
        RETURN.
      ENDIF.
    ENDIF.

    " Case 2: Already YYYYMMDD
    IF strlen( lv_val ) = 8 AND lv_val CO '0123456789'.
      rv_date = lv_val.
      RETURN.
    ENDIF.

    " Case 3: Excel serial date number (e.g. 46341 -> 2026-11-15)
    IF lv_val CO '0123456789.'.
      DATA(lv_days) = CONV i( floor( CONV decfloat34( lv_val ) ) ).
      IF lv_days > 0.
        rv_date = CONV d( '18991230' ) + lv_days.
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD parse_excel_int4.
    DATA(lv_val) = condense( iv_value ).
    REPLACE ALL OCCURRENCES OF ',' IN lv_val WITH ''.
    IF lv_val IS INITIAL.
      RETURN.
    ENDIF.
    rv_int = CONV int4( round( val = CONV decfloat34( lv_val ) dec = 0 ) ).
  ENDMETHOD.

  METHOD parse_excel_dec.
    DATA(lv_val) = condense( iv_value ).
    REPLACE ALL OCCURRENCES OF ',' IN lv_val WITH ''.
    IF lv_val IS INITIAL.
      RETURN.
    ENDIF.
    rv_dec = CONV decfloat34( lv_val ).
  ENDMETHOD.

  METHOD executeMigration.

    READ ENTITIES OF zrefx_i_migration IN LOCAL MODE
    ENTITY Migration FIELDS ( TargetObject ) WITH CORRESPONDING #( keys ) RESULT DATA(lt_jobs)
    ENTITY Migration BY \_ComplaintsItems ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_comp_items)
    ENTITY Migration BY \_ClaimsItems ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_clm_items)
    ENTITY Migration BY \_LandReqItems ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(lt_lreq_items)..

    LOOP AT lt_jobs INTO DATA(ls_job).

      DATA(lv_migration_success) = abap_true.

      CASE ls_job-TargetObject.
        WHEN '01'. " Complaints
          DATA lt_create_comp_target TYPE TABLE FOR CREATE zrefx_i_complaints.

          LOOP AT lt_comp_items INTO DATA(ls_comp) WHERE JobUuid = ls_job-JobUuid.
            APPEND VALUE #( %cid                = ls_comp-ItemUuid
                            Createddate         = ls_comp-Createddate
                            Status              = ls_comp-Status " (06)
                            Vendorid            = ls_comp-Vendorid
                            Vendorcompanyname   = ls_comp-Vendorcompanyname
                            Contactpersonname   = ls_comp-Contactpersonname
                            Contactmobile       = ls_comp-Contactmobile
                            Contactemail        = ls_comp-Contactemail
                            Legalflag           = ls_comp-Legalflag
                            Complaintcategory   = ls_comp-Complaintcategory
                            Sourcechannel       = ls_comp-Sourcechannel
                            Complainttype       = ls_comp-Complainttype
                            Urgency             = ls_comp-Urgency
                            Referencetype       = ls_comp-Referencetype
                            Referenceid         = ls_comp-Referenceid
                            Landid              = ls_comp-Landid
                            Titledeedno         = ls_comp-Titledeedno
                            Projectid           = ls_comp-Projectid
                            Claimreferenceno    = ls_comp-Claimreferenceno
                            Region              = ls_comp-Region
                            Detaileddescription = ls_comp-Detaileddescription
                            Financialimpact     = ls_comp-Financialimpact
                          ) TO lt_create_comp_target.
          ENDLOOP.

          IF lt_create_comp_target IS NOT INITIAL.
            MODIFY ENTITIES OF zrefx_i_complaints
              ENTITY Complaints CREATE FIELDS ( Createddate
                 Status Vendorid Vendorcompanyname
                Contactpersonname Contactmobile Contactemail
                Complaintcategory Sourcechannel Complainttype Urgency
                Referencetype Referenceid Landid Titledeedno Projectid
                Claimreferenceno Region Detaileddescription Financialimpact
              ) WITH lt_create_comp_target
              FAILED DATA(lt_failed_comp)
              REPORTED DATA(lt_rep_comp).
            " IF IT FAILED: Abort the save and show the errors!
            IF lt_failed_comp IS NOT INITIAL.
              lv_migration_success = abap_false.

              " Pass the target BO error messages to the UI popup
              LOOP AT lt_rep_comp-complaints INTO DATA(ls_msg).
                APPEND VALUE #( %tky = ls_job-%tky
                                %msg = ls_msg-%msg ) TO reported-migration.
              ENDLOOP.

            ELSE.
              " Success: Delete staging items
              MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                ENTITY ComplaintsItems DELETE FROM VALUE #( FOR comp_item IN lt_comp_items ( %tky = comp_item-%tky ) ).
            ENDIF.
          ENDIF.

        WHEN '02'. " Claims
          DATA lt_create_clm_target TYPE TABLE FOR CREATE zrefx_i_claims.

          LOOP AT lt_clm_items INTO DATA(ls_clm) WHERE JobUuid = ls_job-JobUuid.
            APPEND VALUE #( %cid                 = ls_clm-ItemUuid
                            Createddate          = ls_clm-Createddate
                            Status               = ls_clm-Status " (06)
                            Vendorid             = ls_clm-Vendorid
                            Contactpersonname    = ls_clm-Contactpersonname
                            Vendorregistrationno = ls_clm-Vendorregistrationno
                            Contactemail         = ls_clm-Contactemail
                            Claimcategory        = ls_clm-Claimcategory
                            Sourcechannel        = ls_clm-Sourcechannel
                            Claimtype            = ls_clm-Claimtype
                            Urgency              = ls_clm-Urgency
                            Referencetype        = ls_clm-Referencetype
                            Referenceid          = ls_clm-Referenceid
                            Leasenumber          = ls_clm-Leasenumber
                            Projectid            = ls_clm-Projectid
                            Projectname          = ls_clm-Projectname
                            Claimreferenceno     = ls_clm-Claimreferenceno
                            Region               = ls_clm-Region
                            City                 = ls_clm-City
                            Claimsubject         = ls_clm-Claimsubject
                            Incidentdate         = ls_clm-Incidentdate
                            Requestedpaymentdate = ls_clm-Requestedpaymentdate
                            Detaileddescription  = ls_clm-Detaileddescription
                            Claimamount          = ls_clm-Claimamount
                          ) TO lt_create_clm_target.
          ENDLOOP.

          IF lt_create_clm_target IS NOT INITIAL.
            MODIFY ENTITIES OF zrefx_i_claims
              ENTITY Claims CREATE FIELDS (
                Status Vendorid Contactpersonname
                Vendorregistrationno Contactemail Claimcategory Sourcechannel
                Claimtype Urgency Referencetype Referenceid Leasenumber
                Projectid Projectname Claimreferenceno Region City
                Claimsubject Incidentdate Requestedpaymentdate
                Detaileddescription Claimamount
              ) WITH lt_create_clm_target
              FAILED DATA(lt_failed_clm)
              REPORTED DATA(lt_rep_clm).

            " IF IT FAILED: We can't abort the save, but we can report the errors
            IF lt_failed_clm IS NOT INITIAL.
              lv_migration_success = abap_false.

              " Pass the target BO error messages to the UI popup
              LOOP AT lt_rep_clm-claims INTO DATA(ls_msg_clm).
                APPEND VALUE #( %tky = ls_job-%tky
                                %msg = ls_msg_clm-%msg ) TO reported-migration.
              ENDLOOP.

            ELSE.
              " Success: Delete staging items
              MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                ENTITY ClaimsItems DELETE FROM VALUE #( FOR clm_item IN lt_clm_items ( %tky = clm_item-%tky ) ).
            ENDIF.

          ENDIF.

        WHEN '03'. " SE Own Land
          DATA lt_lreq_input TYPE zcl_refx_mig_lreq_api=>tt_lreq_input.
          CLEAR lt_lreq_input.

          LOOP AT lt_lreq_items INTO DATA(ls_lreq) WHERE JobUuid = ls_job-JobUuid.
            APPEND VALUE #(
              cid                      = |{ ls_lreq-ItemUuid }|
              requestdate              = ls_lreq-Requestdate
              requesttype              = ls_lreq-Requesttype  " SEC-01A
              statuscode               = ls_lreq-Statuscode   " COMPLETED
              requestdescription       = ls_lreq-Requestdescription
              requestpurpose           = ls_lreq-Requestpurpose
              businessjustification    = ls_lreq-Businessjustification
              priority                 = ls_lreq-Priority
              sourcesubsidiary         = ls_lreq-Sourcesubsidiary
              sourcedepartment         = ls_lreq-Sourcedepartment
              requestor                = ls_lreq-Requestor
              initiatedbyrole          = ls_lreq-Initiatedbyrole
              previousrequestno        = ls_lreq-Previousrequestno
              companycode              = ls_lreq-Companycode
              businessarea             = ls_lreq-Businessarea
              profitcenter             = ls_lreq-Profitcenter
              costcenter               = ls_lreq-Costcenter
              projectname              = ls_lreq-Projectname
              projectname_a            = ls_lreq-Projectname_A
              wbsprojectno             = ls_lreq-Wbsprojectno
              stagegateprojectno       = ls_lreq-Stagegateprojectno
              externalprojectaccountno = ls_lreq-Externalprojectaccountno
              projectbudgetyear        = ls_lreq-Projectbudgetyear
              projectapprovalyear      = ls_lreq-Projectapprovalyear
              projectcostsar           = ls_lreq-Projectcostsar
              projectstartdate         = ls_lreq-Projectstartdate
              projectenddate           = ls_lreq-Projectenddate
              hijristartdate           = ls_lreq-Hijristartdate
              hijrienddate             = ls_lreq-Hijrienddate
              plancompletiondate       = ls_lreq-Plancompletiondate
              actualcompletiondate     = ls_lreq-Actualcompletiondate
              stationtype              = ls_lreq-Stationtype
              voltagekv                = ls_lreq-Voltagekv
              capacitymva              = ls_lreq-Capacitymva
              cablelengthkm            = ls_lreq-Cablelengthkm
              facilitytype             = ls_lreq-Facilitytype
              landcategory             = ls_lreq-Landcategory
              widthmrequested          = ls_lreq-Widthmrequested
              lengthmrequested         = ls_lreq-Lengthmrequested
              areasqmrequested         = ls_lreq-Areasqmrequested
              gislocationlink          = ls_lreq-Gislocationlink
              gisprojectid             = ls_lreq-Gisprojectid
              requestorcomments        = ls_lreq-Requestorcomments
              additionalcomments       = ls_lreq-Additionalcomments
              department               = ls_lreq-Department
            ) TO lt_lreq_input.
          ENDLOOP.

          IF lt_lreq_input IS NOT INITIAL.
            zcl_refx_mig_lreq_api=>create_land_requests(
              EXPORTING
                it_items          = lt_lreq_input
              IMPORTING
                ev_failed         = DATA(lv_lreq_failed)
                et_error_messages = DATA(lt_lreq_errors) ).

            IF lv_lreq_failed = abap_true.
              lv_migration_success = abap_false.

              LOOP AT lt_lreq_errors INTO DATA(lv_err_text).
                APPEND VALUE #(
                  %tky = ls_job-%tky
                  %msg = new_message_with_text(
                           severity = if_abap_behv_message=>severity-error
                           text     = lv_err_text )
                ) TO reported-migration.
              ENDLOOP.
            ELSE.
              " Success: Delete staging items for this job
              MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
                ENTITY LandReqItems DELETE FROM VALUE #(
                  FOR lreq_item IN lt_lreq_items WHERE ( JobUuid = ls_job-JobUuid )
                  ( %tky = lreq_item-%tky ) ).
            ENDIF.
          ENDIF.

      ENDCASE.

      " Final Header Update
      IF lv_migration_success = abap_true.
        MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
          ENTITY Migration UPDATE FIELDS ( Status StatusCriticality FileContent MimeType FileName TemplateContent TemplateMime TemplateName )
          WITH VALUE #( ( %tky = ls_job-%tky
                          Status          = 'Migrated Successfully'
                          StatusCriticality = 3 " Green
                          FileContent     = ''
                          MimeType        = ''
                          FileName        = ''
                          TemplateContent = ''
                          TemplateName    = ''
                          TemplateMime    = '' ) ).
      ELSE.
        " If failed, update status to show error
        MODIFY ENTITIES OF zrefx_i_migration IN LOCAL MODE
          ENTITY Migration UPDATE FIELDS ( Status StatusCriticality )
          WITH VALUE #( ( %tky = ls_job-%tky
                          Status = 'Error: Target application rejected the data.'
                          StatusCriticality = 1 ) ). " Red
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD get_instance_features.

    " 1. Read the current status of the records
    READ ENTITIES OF zrefx_i_migration IN LOCAL MODE
      ENTITY Migration FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_jobs).

    " 2. Evaluate the status. If it contains 'Migrated', disable Edit and Delete!
    result = VALUE #( FOR ls_job IN lt_jobs (
      %tky    = ls_job-%tky
      %update = COND #( WHEN ls_job-Status CS 'Migrated'
                        THEN if_abap_behv=>fc-o-disabled
                        ELSE if_abap_behv=>fc-o-enabled )
      %delete = COND #( WHEN ls_job-Status CS 'Migrated'
                        THEN if_abap_behv=>fc-o-disabled
                        ELSE if_abap_behv=>fc-o-enabled )
      %action-edit = COND #( WHEN ls_job-Status CS 'Migrated'
                             THEN if_abap_behv=>fc-o-disabled
                             ELSE if_abap_behv=>fc-o-enabled )
    ) ).

  ENDMETHOD.

ENDCLASS.
