@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Join Max record with WF for ROW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_WF_ROW_JOIN
  as select from ZREFX_I_WF_ROW
  association [1] to ZREFX_ROW_REPORT_WF_MAX as _max on  $projection.RequestId = _max.request_id
                                                     and $projection.StepCount = _max.StepCount
{
  key      RequestId,
           //  key LogUuid,
  key      StepCount,
           WfInstanceId,
           Approvalstep,
           Approvalstepdesc,
           ApproverEmail,
           CurrentStatus,
           CurrentOwner,
           Currentownerdesig,
           OrganizationField,
           Comments,
           Region,
           SubmissionDate,
           DecisionOutcome
}
where
      RequestId = _max.request_id
  and StepCount = _max.StepCount and StepCount is not initial
