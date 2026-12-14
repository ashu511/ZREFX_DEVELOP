@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Other City for Eminent Other City'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_OTHER_CITY_VH
  as select distinct from zrefx_emd_req
{
      //      @EndUserText.label: 'Request ID'
      //  key request_id,
      @EndUserText.label: 'Other City'
  key othercity
} where othercity != ''
