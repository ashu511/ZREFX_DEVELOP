"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>ZREFX_API_LAND_AUDIT_SRV</em>
CLASS zrefx_cl_update_land_audit DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type AS_ON
        as_on           TYPE string,
        "! Used for primitive type BUILDING
        building        TYPE string,
        "! Used for primitive type BUSINESS_ENTITY
        business_entity TYPE string,
        "! Used for primitive type CITY
        city            TYPE string,
        "! Used for primitive type COMPANY_CODE
        company_code    TYPE string,
        "! Used for primitive type CONTRACT_TYPE
        contract_type   TYPE string,
        "! Used for primitive type DISTRICT
        district        TYPE string,
        "! Used for primitive type FACILITY_TYPE
        facility_type   TYPE string,
        "! Used for primitive type LAND
        land            TYPE string,
        "! Used for primitive type POSTAL_CODE
        postal_code     TYPE string,
        "! Used for primitive type PROPERTY_TYPE
        property_type   TYPE string,
        "! Used for primitive type PROPERTY_USAGE
        property_usage  TYPE string,
        "! Used for primitive type STATUS
        status          TYPE string,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function FetchReport</p>
      "! <em>with the internal name</em> FETCH_REPORT
      BEGIN OF tys_parameters_1,
        "! Building
        building        TYPE string,
        "! Status
        status          TYPE string,
        "! PropertyUsage
        property_usage  TYPE string,
        "! PostalCode
        postal_code     TYPE string,
        "! Land
        land            TYPE string,
        "! AsOn
        as_on           TYPE string,
        "! ContractType
        contract_type   TYPE string,
        "! FacilityType
        facility_type   TYPE string,
        "! PropertyType
        property_type   TYPE string,
        "! District
        district        TYPE string,
        "! City
        city            TYPE string,
        "! BusinessEntity
        business_entity TYPE string,
        "! CompanyCode
        company_code    TYPE string,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_BUILDING</p>
      BEGIN OF tys_zrefx_building,
        "! <em>Key property</em> BuildingNo
        building_no TYPE c LENGTH 8,
        "! Description
        description TYPE c LENGTH 60,
      END OF tys_zrefx_building,
      "! <p class="shorttext synchronized">List of ZREFX_BUILDING</p>
      tyt_zrefx_building TYPE STANDARD TABLE OF tys_zrefx_building WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_BUSINESS_ENTITY</p>
      BEGIN OF tys_zrefx_business_entity,
        "! <em>Key property</em> BusinessEntity
        business_entity TYPE c LENGTH 8,
        "! Description
        description     TYPE c LENGTH 60,
      END OF tys_zrefx_business_entity,
      "! <p class="shorttext synchronized">List of ZREFX_BUSINESS_ENTITY</p>
      tyt_zrefx_business_entity TYPE STANDARD TABLE OF tys_zrefx_business_entity WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_CITY</p>
      BEGIN OF tys_zrefx_city,
        "! <em>Key property</em> BusinessEntity
        business_entity TYPE c LENGTH 8,
        "! <em>Key property</em> City
        city            TYPE c LENGTH 20,
      END OF tys_zrefx_city,
      "! <p class="shorttext synchronized">List of ZREFX_CITY</p>
      tyt_zrefx_city TYPE STANDARD TABLE OF tys_zrefx_city WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_CONTRACT_TYPE</p>
      BEGIN OF tys_zrefx_contract_type,
        "! <em>Key property</em> ContractType
        contract_type TYPE c LENGTH 4,
        "! Description
        description   TYPE c LENGTH 30,
      END OF tys_zrefx_contract_type,
      "! <p class="shorttext synchronized">List of ZREFX_CONTRACT_TYPE</p>
      tyt_zrefx_contract_type TYPE STANDARD TABLE OF tys_zrefx_contract_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_FACILITY_TYPE</p>
      BEGIN OF tys_zrefx_facility_type,
        "! <em>Key property</em> FacilityType
        facility_type TYPE c LENGTH 2,
        "! Description
        description   TYPE c LENGTH 30,
      END OF tys_zrefx_facility_type,
      "! <p class="shorttext synchronized">List of ZREFX_FACILITY_TYPE</p>
      tyt_zrefx_facility_type TYPE STANDARD TABLE OF tys_zrefx_facility_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_LAND</p>
      BEGIN OF tys_zrefx_land,
        "! <em>Key property</em> LandNo
        land_no     TYPE c LENGTH 8,
        "! Description
        description TYPE c LENGTH 60,
      END OF tys_zrefx_land,
      "! <p class="shorttext synchronized">List of ZREFX_LAND</p>
      tyt_zrefx_land TYPE STANDARD TABLE OF tys_zrefx_land WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_LAND_AUDIT</p>
      BEGIN OF tys_zrefx_land_audit,
        "! <em>Key property</em> AuditId
        audit_id      TYPE c LENGTH 16,
        "! <em>Key property</em> LandNo
        land_no       TYPE c LENGTH 8,
        "! <em>Key property</em> Bukrs
        bukrs         TYPE c LENGTH 4,
        "! <em>Key property</em> Rebdbeno
        rebdbeno      TYPE c LENGTH 8,
        "! AuditDate
        audit_date    TYPE timestampl,
        "! Requester
        requester     TYPE c LENGTH 30,
        "! Approver
        approver      TYPE c LENGTH 30,
        "! Status
        status        TYPE c LENGTH 2,
        "! RequestDate
        request_date  TYPE timestampl,
        "! ApprovedDate
        approved_date TYPE timestampl,
      END OF tys_zrefx_land_audit,
      "! <p class="shorttext synchronized">List of ZREFX_LAND_AUDIT</p>
      tyt_zrefx_land_audit TYPE STANDARD TABLE OF tys_zrefx_land_audit WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_OCCUPANCY_ITEM</p>
      BEGIN OF tys_zrefx_occupancy_item,
        "! <em>Key property</em> CompanyCode
        company_code            TYPE c LENGTH 4,
        "! AsOn
        as_on                   TYPE timestampl,
        "! <em>Key property</em> BusinessEntity
        business_entity         TYPE c LENGTH 8,
        "! <em>Key property</em> Land
        land                    TYPE c LENGTH 8,
        "! PropertyDescription
        property_description    TYPE c LENGTH 30,
        "! LegacyID
        legacy_id               TYPE c LENGTH 8,
        "! City
        city                    TYPE c LENGTH 20,
        "! District
        district                TYPE c LENGTH 30,
        "! PostalCode
        postal_code             TYPE c LENGTH 5,
        "! Longitude
        longitude               TYPE c LENGTH 20,
        "! Latitude
        latitude                TYPE c LENGTH 20,
        "! GISLink
        gislink                 TYPE c LENGTH 150,
        "! PropertyType
        property_type           TYPE c LENGTH 20,
        "! FacilityType
        facility_type           TYPE c LENGTH 30,
        "! PropertyUsage
        property_usage          TYPE c LENGTH 30,
        "! TotalMeasurementValue
        total_measurement_value TYPE p LENGTH 9 DECIMALS 4,
        "! <em>Key property</em> ContractNo
        contract_no             TYPE c LENGTH 13,
        "! <em>Key property</em> ContractType
        contract_type           TYPE c LENGTH 4,
        "! Partner
        partner                 TYPE c LENGTH 10,
        "! PartnerDescr
        partner_descr           TYPE c LENGTH 40,
        "! ContractStartDate
        contract_start_date     TYPE timestampl,
        "! ContractEndDate
        contract_end_date       TYPE timestampl,
        "! ContractMeasurement
        contract_measurement    TYPE p LENGTH 9 DECIMALS 4,
        "! RemainingSpace
        remaining_space         TYPE p LENGTH 9 DECIMALS 4,
        "! OccupancyPercentage
        occupancy_percentage    TYPE p LENGTH 9 DECIMALS 4,
        "! Status
        status                  TYPE c LENGTH 25,
        "! CreatedBy
        created_by              TYPE c LENGTH 12,
        "! CreatedOn
        created_on              TYPE timestampl,
        "! LastChangedBy
        last_changed_by         TYPE c LENGTH 12,
        "! LastChangedOn
        last_changed_on         TYPE timestampl,
        "! <em>Key property</em> BuildingNo
        building_no             TYPE c LENGTH 8,
        "! ValidFrom
        valid_from              TYPE timestampl,
        "! ValidTo
        valid_to                TYPE timestampl,
        "! Region
        region                  TYPE c LENGTH 3,
        "! Street
        street                  TYPE c LENGTH 60,
        "! HouseNo
        house_no                TYPE c LENGTH 10,
        "! CompanyName
        company_name            TYPE c LENGTH 25,
        "! BusinessEntityName
        business_entity_name    TYPE c LENGTH 30,
        "! BuildingName
        building_name           TYPE c LENGTH 60,
        "! ContractDescription
        contract_description    TYPE c LENGTH 80,
        "! ContractStatus
        contract_status         TYPE c LENGTH 18,
        "! OwnershipType
        ownership_type          TYPE c LENGTH 1,
        "! MeasurementType
        measurement_type        TYPE c LENGTH 4,
      END OF tys_zrefx_occupancy_item,
      "! <p class="shorttext synchronized">List of ZREFX_OCCUPANCY_ITEM</p>
      tyt_zrefx_occupancy_item TYPE STANDARD TABLE OF tys_zrefx_occupancy_item WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_PROPERTY_TYPE</p>
      BEGIN OF tys_zrefx_property_type,
        "! <em>Key property</em> PropertyType
        property_type TYPE c LENGTH 4,
        "! Description
        description   TYPE c LENGTH 20,
      END OF tys_zrefx_property_type,
      "! <p class="shorttext synchronized">List of ZREFX_PROPERTY_TYPE</p>
      tyt_zrefx_property_type TYPE STANDARD TABLE OF tys_zrefx_property_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_PROPERTY_USAGE</p>
      BEGIN OF tys_zrefx_property_usage,
        "! <em>Key property</em> PropertyUsage
        property_usage TYPE c LENGTH 4,
        "! Description
        description    TYPE c LENGTH 30,
      END OF tys_zrefx_property_usage,
      "! <p class="shorttext synchronized">List of ZREFX_PROPERTY_USAGE</p>
      tyt_zrefx_property_usage TYPE STANDARD TABLE OF tys_zrefx_property_usage WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_REGION</p>
      BEGIN OF tys_zrefx_region,
        "! <em>Key property</em> City
        city        TYPE c LENGTH 20,
        "! <em>Key property</em> District
        district    TYPE c LENGTH 30,
        "! <em>Key property</em> PostalCode
        postal_code TYPE c LENGTH 5,
      END OF tys_zrefx_region,
      "! <p class="shorttext synchronized">List of ZREFX_REGION</p>
      tyt_zrefx_region TYPE STANDARD TABLE OF tys_zrefx_region WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ZREFX_STATUS</p>
      BEGIN OF tys_zrefx_status,
        "! <em>Key property</em> Status
        status TYPE c LENGTH 25,
      END OF tys_zrefx_status,
      "! <p class="shorttext synchronized">List of ZREFX_STATUS</p>
      tyt_zrefx_status TYPE STANDARD TABLE OF tys_zrefx_status WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! ZREFX_BUILDINGSet
        "! <br/> Collection of type 'ZREFX_BUILDING'
        zrefx_buildingset        TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_BUILDINGSET',
        "! ZREFX_BUSINESS_ENTITYSet
        "! <br/> Collection of type 'ZREFX_BUSINESS_ENTITY'
        zrefx_business_entityset TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_BUSINESS_ENTITYSET',
        "! ZREFX_CITYSet
        "! <br/> Collection of type 'ZREFX_CITY'
        zrefx_cityset            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_CITYSET',
        "! ZREFX_CONTRACT_TYPESet
        "! <br/> Collection of type 'ZREFX_CONTRACT_TYPE'
        zrefx_contract_typeset   TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_CONTRACT_TYPESET',
        "! ZREFX_FACILITY_TYPESet
        "! <br/> Collection of type 'ZREFX_FACILITY_TYPE'
        zrefx_facility_typeset   TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_FACILITY_TYPESET',
        "! ZREFX_LANDSet
        "! <br/> Collection of type 'ZREFX_LAND'
        zrefx_landset            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_LANDSET',
        "! ZREFX_LAND_AUDITSet
        "! <br/> Collection of type 'ZREFX_LAND_AUDIT'
        zrefx_land_auditset      TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_LAND_AUDITSET',
        "! ZREFX_OCCUPANCY_ITEMSet
        "! <br/> Collection of type 'ZREFX_OCCUPANCY_ITEM'
        zrefx_occupancy_itemset  TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_OCCUPANCY_ITEMSET',
        "! ZREFX_PROPERTY_TYPESet
        "! <br/> Collection of type 'ZREFX_PROPERTY_TYPE'
        zrefx_property_typeset   TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_PROPERTY_TYPESET',
        "! ZREFX_PROPERTY_USAGESet
        "! <br/> Collection of type 'ZREFX_PROPERTY_USAGE'
        zrefx_property_usageset  TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_PROPERTY_USAGESET',
        "! ZREFX_REGIONSet
        "! <br/> Collection of type 'ZREFX_REGION'
        zrefx_regionset          TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_REGIONSET',
        "! ZREFX_STATUSSet
        "! <br/> Collection of type 'ZREFX_STATUS'
        zrefx_statusset          TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'ZREFX_STATUSSET',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! FetchReport
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        fetch_report TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'FETCH_REPORT',
      END OF gcs_function_import.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the bound functions</p>
      BEGIN OF gcs_bound_function,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_bound_function.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for ZREFX_BUILDING</p>
        "! See also structure type {@link ..tys_zrefx_building}
        BEGIN OF zrefx_building,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_building,
        "! <p class="shorttext synchronized">Internal names for ZREFX_BUSINESS_ENTITY</p>
        "! See also structure type {@link ..tys_zrefx_business_entity}
        BEGIN OF zrefx_business_entity,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_business_entity,
        "! <p class="shorttext synchronized">Internal names for ZREFX_CITY</p>
        "! See also structure type {@link ..tys_zrefx_city}
        BEGIN OF zrefx_city,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_city,
        "! <p class="shorttext synchronized">Internal names for ZREFX_CONTRACT_TYPE</p>
        "! See also structure type {@link ..tys_zrefx_contract_type}
        BEGIN OF zrefx_contract_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_contract_type,
        "! <p class="shorttext synchronized">Internal names for ZREFX_FACILITY_TYPE</p>
        "! See also structure type {@link ..tys_zrefx_facility_type}
        BEGIN OF zrefx_facility_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_facility_type,
        "! <p class="shorttext synchronized">Internal names for ZREFX_LAND</p>
        "! See also structure type {@link ..tys_zrefx_land}
        BEGIN OF zrefx_land,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! LandToLandAudit
            land_to_land_audit TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'LAND_TO_LAND_AUDIT',
          END OF navigation,
        END OF zrefx_land,
        "! <p class="shorttext synchronized">Internal names for ZREFX_LAND_AUDIT</p>
        "! See also structure type {@link ..tys_zrefx_land_audit}
        BEGIN OF zrefx_land_audit,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_land_audit,
        "! <p class="shorttext synchronized">Internal names for ZREFX_OCCUPANCY_ITEM</p>
        "! See also structure type {@link ..tys_zrefx_occupancy_item}
        BEGIN OF zrefx_occupancy_item,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_occupancy_item,
        "! <p class="shorttext synchronized">Internal names for ZREFX_PROPERTY_TYPE</p>
        "! See also structure type {@link ..tys_zrefx_property_type}
        BEGIN OF zrefx_property_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_property_type,
        "! <p class="shorttext synchronized">Internal names for ZREFX_PROPERTY_USAGE</p>
        "! See also structure type {@link ..tys_zrefx_property_usage}
        BEGIN OF zrefx_property_usage,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_property_usage,
        "! <p class="shorttext synchronized">Internal names for ZREFX_REGION</p>
        "! See also structure type {@link ..tys_zrefx_region}
        BEGIN OF zrefx_region,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_region,
        "! <p class="shorttext synchronized">Internal names for ZREFX_STATUS</p>
        "! See also structure type {@link ..tys_zrefx_status}
        BEGIN OF zrefx_status,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF zrefx_status,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define ZREFX_BUILDING</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_building RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_BUSINESS_ENTITY</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_business_entity RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_CITY</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_city RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_CONTRACT_TYPE</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_contract_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_FACILITY_TYPE</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_facility_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_LAND</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_land RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_LAND_AUDIT</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_land_audit RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_OCCUPANCY_ITEM</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_occupancy_item RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_PROPERTY_TYPE</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_property_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_PROPERTY_USAGE</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_property_usage RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_REGION</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_region RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ZREFX_STATUS</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_zrefx_status RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define FetchReport</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_fetch_report RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZREFX_CL_UPDATE_LAND_AUDIT IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'ZREFX_API_LAND_AUDIT_SRV' ) ##NO_TEXT.

    def_zrefx_building( ).
    def_zrefx_business_entity( ).
    def_zrefx_city( ).
    def_zrefx_contract_type( ).
    def_zrefx_facility_type( ).
    def_zrefx_land( ).
    def_zrefx_land_audit( ).
    def_zrefx_occupancy_item( ).
    def_zrefx_property_type( ).
    def_zrefx_property_usage( ).
    def_zrefx_region( ).
    def_zrefx_status( ).
    def_fetch_report( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'AS_ON'
                            iv_element             = VALUE tys_types_for_prim_types-as_on( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'BUILDING'
                            iv_element             = VALUE tys_types_for_prim_types-building( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'BUSINESS_ENTITY'
                            iv_element             = VALUE tys_types_for_prim_types-business_entity( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CITY'
                            iv_element             = VALUE tys_types_for_prim_types-city( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'COMPANY_CODE'
                            iv_element             = VALUE tys_types_for_prim_types-company_code( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONTRACT_TYPE'
                            iv_element             = VALUE tys_types_for_prim_types-contract_type( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'DISTRICT'
                            iv_element             = VALUE tys_types_for_prim_types-district( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'FACILITY_TYPE'
                            iv_element             = VALUE tys_types_for_prim_types-facility_type( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'LAND'
                            iv_element             = VALUE tys_types_for_prim_types-land( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'POSTAL_CODE'
                            iv_element             = VALUE tys_types_for_prim_types-postal_code( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PROPERTY_TYPE'
                            iv_element             = VALUE tys_types_for_prim_types-property_type( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PROPERTY_USAGE'
                            iv_element             = VALUE tys_types_for_prim_types-property_usage( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'STATUS'
                            iv_element             = VALUE tys_types_for_prim_types-status( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

  ENDMETHOD.


  METHOD def_fetch_report.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'FETCH_REPORT' ).
    lo_function->set_edm_name( 'FetchReport' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).

    lo_function_import = lo_function->create_function_import( 'FETCH_REPORT' ).
    lo_function_import->set_edm_name( 'FetchReport' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'GET' ).


    lo_parameter = lo_function->create_parameter( 'BUILDING' ).
    lo_parameter->set_edm_name( 'Building' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'BUILDING' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'STATUS' ).
    lo_parameter->set_edm_name( 'Status' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'STATUS' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'PROPERTY_USAGE' ).
    lo_parameter->set_edm_name( 'PropertyUsage' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PROPERTY_USAGE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'POSTAL_CODE' ).
    lo_parameter->set_edm_name( 'PostalCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'POSTAL_CODE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'LAND' ).
    lo_parameter->set_edm_name( 'Land' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'LAND' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'AS_ON' ).
    lo_parameter->set_edm_name( 'AsOn' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'AS_ON' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONTRACT_TYPE' ).
    lo_parameter->set_edm_name( 'ContractType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONTRACT_TYPE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'FACILITY_TYPE' ).
    lo_parameter->set_edm_name( 'FacilityType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'FACILITY_TYPE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'PROPERTY_TYPE' ).
    lo_parameter->set_edm_name( 'PropertyType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PROPERTY_TYPE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'DISTRICT' ).
    lo_parameter->set_edm_name( 'District' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'DISTRICT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CITY' ).
    lo_parameter->set_edm_name( 'City' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CITY' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'BUSINESS_ENTITY' ).
    lo_parameter->set_edm_name( 'BusinessEntity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'BUSINESS_ENTITY' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'COMPANY_CODE' ).
    lo_parameter->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'COMPANY_CODE' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'ZREFX_OCCUPANCY_ITEM' ).
    lo_return->set_is_collection( ).

  ENDMETHOD.


  METHOD def_zrefx_building.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_BUILDING'
                                    is_structure              = VALUE tys_zrefx_building( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_BUILDING' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_BUILDINGSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_BUILDINGSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUILDING_NO' ).
    lo_primitive_property->set_edm_name( 'BuildingNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_business_entity.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_BUSINESS_ENTITY'
                                    is_structure              = VALUE tys_zrefx_business_entity( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_BUSINESS_ENTITY' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_BUSINESS_ENTITYSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_BUSINESS_ENTITYSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ENTITY' ).
    lo_primitive_property->set_edm_name( 'BusinessEntity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_city.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_CITY'
                                    is_structure              = VALUE tys_zrefx_city( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_CITY' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_CITYSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_CITYSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ENTITY' ).
    lo_primitive_property->set_edm_name( 'BusinessEntity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CITY' ).
    lo_primitive_property->set_edm_name( 'City' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

  ENDMETHOD.


  METHOD def_zrefx_contract_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_CONTRACT_TYPE'
                                    is_structure              = VALUE tys_zrefx_contract_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_CONTRACT_TYPE' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_CONTRACT_TYPESET' ).
    lo_entity_set->set_edm_name( 'ZREFX_CONTRACT_TYPESet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_TYPE' ).
    lo_primitive_property->set_edm_name( 'ContractType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_facility_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_FACILITY_TYPE'
                                    is_structure              = VALUE tys_zrefx_facility_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_FACILITY_TYPE' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_FACILITY_TYPESET' ).
    lo_entity_set->set_edm_name( 'ZREFX_FACILITY_TYPESet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'FACILITY_TYPE' ).
    lo_primitive_property->set_edm_name( 'FacilityType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_land.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_LAND'
                                    is_structure              = VALUE tys_zrefx_land( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_LAND' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_LANDSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_LANDSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAND_NO' ).
    lo_primitive_property->set_edm_name( 'LandNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

    lo_navigation_property = lo_entity_type->create_navigation_property( 'LAND_TO_LAND_AUDIT' ).
    lo_navigation_property->set_edm_name( 'LandToLandAudit' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'ZREFX_LAND_AUDIT' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).

  ENDMETHOD.


  METHOD def_zrefx_land_audit.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_LAND_AUDIT'
                                    is_structure              = VALUE tys_zrefx_land_audit( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_LAND_AUDIT' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_LAND_AUDITSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_LAND_AUDITSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'AUDIT_ID' ).
    lo_primitive_property->set_edm_name( 'AuditId' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 16 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAND_NO' ).
    lo_primitive_property->set_edm_name( 'LandNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUKRS' ).
    lo_primitive_property->set_edm_name( 'Bukrs' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REBDBENO' ).
    lo_primitive_property->set_edm_name( 'Rebdbeno' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'AUDIT_DATE' ).
    lo_primitive_property->set_edm_name( 'AuditDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REQUESTER' ).
    lo_primitive_property->set_edm_name( 'Requester' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'APPROVER' ).
    lo_primitive_property->set_edm_name( 'Approver' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STATUS' ).
    lo_primitive_property->set_edm_name( 'Status' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REQUEST_DATE' ).
    lo_primitive_property->set_edm_name( 'RequestDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'APPROVED_DATE' ).
    lo_primitive_property->set_edm_name( 'ApprovedDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_zrefx_occupancy_item.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_OCCUPANCY_ITEM'
                                    is_structure              = VALUE tys_zrefx_occupancy_item( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_OCCUPANCY_ITEM' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_OCCUPANCY_ITEMSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_OCCUPANCY_ITEMSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_CODE' ).
    lo_primitive_property->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'AS_ON' ).
    lo_primitive_property->set_edm_name( 'AsOn' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ENTITY' ).
    lo_primitive_property->set_edm_name( 'BusinessEntity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAND' ).
    lo_primitive_property->set_edm_name( 'Land' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPERTY_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'PropertyDescription' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LEGACY_ID' ).
    lo_primitive_property->set_edm_name( 'LegacyID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CITY' ).
    lo_primitive_property->set_edm_name( 'City' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DISTRICT' ).
    lo_primitive_property->set_edm_name( 'District' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'POSTAL_CODE' ).
    lo_primitive_property->set_edm_name( 'PostalCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONGITUDE' ).
    lo_primitive_property->set_edm_name( 'Longitude' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LATITUDE' ).
    lo_primitive_property->set_edm_name( 'Latitude' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GISLINK' ).
    lo_primitive_property->set_edm_name( 'GISLink' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 150 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPERTY_TYPE' ).
    lo_primitive_property->set_edm_name( 'PropertyType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FACILITY_TYPE' ).
    lo_primitive_property->set_edm_name( 'FacilityType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPERTY_USAGE' ).
    lo_primitive_property->set_edm_name( 'PropertyUsage' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TOTAL_MEASUREMENT_VALUE' ).
    lo_primitive_property->set_edm_name( 'TotalMeasurementValue' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 17 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_NO' ).
    lo_primitive_property->set_edm_name( 'ContractNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_TYPE' ).
    lo_primitive_property->set_edm_name( 'ContractType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PARTNER' ).
    lo_primitive_property->set_edm_name( 'Partner' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PARTNER_DESCR' ).
    lo_primitive_property->set_edm_name( 'PartnerDescr' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_START_DATE' ).
    lo_primitive_property->set_edm_name( 'ContractStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_END_DATE' ).
    lo_primitive_property->set_edm_name( 'ContractEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_MEASUREMENT' ).
    lo_primitive_property->set_edm_name( 'ContractMeasurement' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 17 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REMAINING_SPACE' ).
    lo_primitive_property->set_edm_name( 'RemainingSpace' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 17 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OCCUPANCY_PERCENTAGE' ).
    lo_primitive_property->set_edm_name( 'OccupancyPercentage' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 17 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STATUS' ).
    lo_primitive_property->set_edm_name( 'Status' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY' ).
    lo_primitive_property->set_edm_name( 'CreatedBy' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_ON' ).
    lo_primitive_property->set_edm_name( 'CreatedOn' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY' ).
    lo_primitive_property->set_edm_name( 'LastChangedBy' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_ON' ).
    lo_primitive_property->set_edm_name( 'LastChangedOn' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUILDING_NO' ).
    lo_primitive_property->set_edm_name( 'BuildingNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VALID_FROM' ).
    lo_primitive_property->set_edm_name( 'ValidFrom' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VALID_TO' ).
    lo_primitive_property->set_edm_name( 'ValidTo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REGION' ).
    lo_primitive_property->set_edm_name( 'Region' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STREET' ).
    lo_primitive_property->set_edm_name( 'Street' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HOUSE_NO' ).
    lo_primitive_property->set_edm_name( 'HouseNo' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_NAME' ).
    lo_primitive_property->set_edm_name( 'CompanyName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_ENTITY_NAME' ).
    lo_primitive_property->set_edm_name( 'BusinessEntityName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUILDING_NAME' ).
    lo_primitive_property->set_edm_name( 'BuildingName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'ContractDescription' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_STATUS' ).
    lo_primitive_property->set_edm_name( 'ContractStatus' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OWNERSHIP_TYPE' ).
    lo_primitive_property->set_edm_name( 'OwnershipType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MEASUREMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'MeasurementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_property_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_PROPERTY_TYPE'
                                    is_structure              = VALUE tys_zrefx_property_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_PROPERTY_TYPE' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_PROPERTY_TYPESET' ).
    lo_entity_set->set_edm_name( 'ZREFX_PROPERTY_TYPESet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPERTY_TYPE' ).
    lo_primitive_property->set_edm_name( 'PropertyType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_property_usage.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_PROPERTY_USAGE'
                                    is_structure              = VALUE tys_zrefx_property_usage( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_PROPERTY_USAGE' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_PROPERTY_USAGESET' ).
    lo_entity_set->set_edm_name( 'ZREFX_PROPERTY_USAGESet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPERTY_USAGE' ).
    lo_primitive_property->set_edm_name( 'PropertyUsage' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_zrefx_region.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_REGION'
                                    is_structure              = VALUE tys_zrefx_region( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_REGION' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_REGIONSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_REGIONSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CITY' ).
    lo_primitive_property->set_edm_name( 'City' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DISTRICT' ).
    lo_primitive_property->set_edm_name( 'District' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'POSTAL_CODE' ).
    lo_primitive_property->set_edm_name( 'PostalCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

  ENDMETHOD.


  METHOD def_zrefx_status.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'ZREFX_STATUS'
                                    is_structure              = VALUE tys_zrefx_status( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ZREFX_STATUS' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'ZREFX_STATUSSET' ).
    lo_entity_set->set_edm_name( 'ZREFX_STATUSSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'STATUS' ).
    lo_primitive_property->set_edm_name( 'Status' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

  ENDMETHOD.
ENDCLASS.
