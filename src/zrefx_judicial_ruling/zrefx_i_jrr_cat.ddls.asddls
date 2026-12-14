@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Category - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_CAT
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_CAT' )
{
      @EndUserText.label: 'Ruling Category'
      @ObjectModel.text.element: ['RulingCatDesc']
  key value_low as RulingCat,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as RulingCatDesc
}
where
  language = $session.system_language
