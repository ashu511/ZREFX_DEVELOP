@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Ruling Status VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_RULSTS
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_RULSTS' )
{
      @UI.hidden: true
  key language  as Language,
      @ObjectModel.text.element: ['RulingStatusDesc']
  key value_low as RulingStatus,
      text      as RulingStatusDesc
}
where
  language = $session.system_language
