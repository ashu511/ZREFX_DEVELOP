@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Settlement Type - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_SETTLE
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_SETTLE' )
{
      @EndUserText.label: 'Settlement Type'
      @ObjectModel.text.element: ['SettleTypeDesc']
  key value_low as SettleType,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as SettleTypeDesc
}
where
  language = $session.system_language
