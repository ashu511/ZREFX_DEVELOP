@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Eminent Domain Type'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_TYPE
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DO_EMD_TYPE' )
{
      @EndUserText.label: 'Eminent Domain Type'
      @ObjectModel.text.element: ['EmdTypeDesc']
  key value_low as EmdType,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as EmdTypeDesc
}
where
  language = $session.system_language
