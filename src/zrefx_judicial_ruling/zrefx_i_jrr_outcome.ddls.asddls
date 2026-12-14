@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Outcome - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_OUTCOME
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_OUTCOME' )
{
      @EndUserText.label: 'Case Outcome'
      @ObjectModel.text.element: ['CaseOutcomeDesc']
  key value_low as CaseOutcome,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as CaseOutcomeDesc
}
where
  language = $session.system_language
