@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for GOV Request Id'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GOV_ID_VH
  as select from zrefx_gl
{
      @EndUserText.label:'Request Id'
  key request_id as RequestId
}
