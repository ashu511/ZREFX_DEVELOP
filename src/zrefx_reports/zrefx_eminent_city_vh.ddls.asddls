@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'City Value help in Eminent Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_CITY_VH
  as select from zrefx_emd_req
{
      @EndUserText.label:'Request Id'
  key request_id,
      @EndUserText.label:'City'
  key city
}
