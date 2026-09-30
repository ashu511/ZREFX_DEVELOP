@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Last record for ROW Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_ROW_REPORT_WF_MAX
  as select from zrefx_wf_row
{
  key request_id,
  key    max( stepcount ) as StepCount
}
group by
  request_id;
