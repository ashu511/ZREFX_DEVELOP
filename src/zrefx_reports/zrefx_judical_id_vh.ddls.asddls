@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Realestate  ID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_JUDICAL_ID_VH
  as select from zrefx_jrr_req
{
      @EndUserText.label:'Request Id'
  key request_id
}
