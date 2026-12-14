@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Facility Component'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_SRV_FAC_COMP
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZREFX_DOM_FAC_COMP' )
{
      @EndUserText.label: 'Facility Component'
      @ObjectModel.text.element: ['FacCompDesc']
  key value_low as FacComp,

      @Semantics.language: true
      @UI.hidden: true
  key language  as Language,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      text      as FacCompDesc
}
where
  language = $session.system_language
