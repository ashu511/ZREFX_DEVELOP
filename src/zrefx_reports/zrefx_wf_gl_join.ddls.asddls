@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GL Report WF max record'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_WF_GL_JOIN as select from ZREFX_I_GL_WORKFLOW_INSTANCE
  association [1] to ZREFX_GL_REPORT_WF_MAX as _max on  $projection.RequestId = _max.request_id
                                                     and $projection.StepCount = _max.StepCount
{
  key      RequestId,
           //  key LogUuid,
  key      StepCount,
           WfInstanceId,
           ApprovalStep,
           ApprovalStepDesc,
           ApproverEmail,
           CurrentStatus,
           CurrentOwner,
           CurrentOwnerDesig,
           OrganizationField,
           Comments,
           Region,
           SubmissionDate,
           DecisionOutcome
}
where
      RequestId = _max.request_id
  and StepCount = _max.StepCount and StepCount is not initial
