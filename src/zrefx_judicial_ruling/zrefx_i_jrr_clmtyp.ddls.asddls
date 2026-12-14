@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Ruling Claim Type - VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_CLMTYP
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_JRR_CLMTYP' )
{
      @EndUserText.label: 'Claim Type'
      @ObjectModel.text.element: ['ClaimTypeDesc']
  key value_low as ClaimType,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as ClaimTypeDesc
}
where
  language = $session.system_language
