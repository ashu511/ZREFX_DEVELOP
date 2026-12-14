@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Status'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_DOV_LANDAUDIT_STATUS   as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DO_LANDAUDIT_STATUS' )
{
  key value_low as Value,
      @Semantics.language: true
  key language,
      @Semantics.text: true
      text      as Description
}
where
  language = $session.system_language
