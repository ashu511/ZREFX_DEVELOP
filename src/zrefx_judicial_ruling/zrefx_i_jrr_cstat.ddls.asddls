@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Case Status - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_CSTAT
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_CSTAT' )
{
      @EndUserText.label: 'Case Status'
      @ObjectModel.text.element: ['CaseStatusDesc']
  key value_low as CaseStatus,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as CaseStatusDesc
}
where
  language = $session.system_language
