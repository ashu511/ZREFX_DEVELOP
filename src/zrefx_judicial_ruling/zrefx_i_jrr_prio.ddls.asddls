@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Priority - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_PRIO
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_PRIO' )
{
      @EndUserText.label: 'Priority'
      @ObjectModel.text.element: ['PriorityDesc']
  key value_low as Priority,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as PriorityDesc
}
where
  language = $session.system_language
