@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Stage gate No'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_STAGE_VH
  as select from zrefx_row

{
@EndUserText.label:'Request Id'
  key request_id         as RequestId,
  @EndUserText.label:'Stage Gate'
      stagegateprojectno as StageGate
}
where
  stagegateprojectno != ''
