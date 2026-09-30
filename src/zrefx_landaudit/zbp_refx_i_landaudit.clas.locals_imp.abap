CLASS lhc_LandAudit DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR LandAudit RESULT result.

ENDCLASS.

CLASS lhc_LandAudit IMPLEMENTATION.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      " Example check:
      " IF user_has_create_auth = abap_true.
      "   result-%create = if_abap_behv=>auth-allowed.
      " ELSE.
      "   result-%create = if_abap_behv=>auth-unauthorized.
      " ENDIF.
    ENDIF.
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
  ENDMETHOD.

  METHOD save_modified.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
