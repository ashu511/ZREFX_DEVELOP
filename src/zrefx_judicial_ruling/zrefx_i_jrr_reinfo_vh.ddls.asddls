@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'JRR Real Estate Info - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_REINFO_VH
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_REINFO' )
{
      @EndUserText.label: 'Real Estate Info'
      @ObjectModel.text.element: ['InfoCodeDesc']
  key value_low as InfoCode,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as InfoCodeDesc
}
where
  language = $session.system_language
