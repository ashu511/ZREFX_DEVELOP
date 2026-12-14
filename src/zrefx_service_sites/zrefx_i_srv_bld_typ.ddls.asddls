@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Building Type'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_SRV_BLD_TYP
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_BLD_TYP' )
{
      @EndUserText.label: 'Building Type'
      @ObjectModel.text.element: ['BldTypDesc']
  key value_low as BldTyp,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as BldTypDesc
}
where
  language = $session.system_language
