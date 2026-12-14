@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Workflow Log - Interface'
define view entity ZREFX_I_SRV_WF
  as select from zrefx_srv_wf
  association to parent ZREFX_I_SRV_REQ as _SrvRequest on $projection.RequestId = _SrvRequest.RequestId
{
  key request_id         as RequestId,
  key log_uuid           as LogUuid,
      wf_instance_id     as WfInstanceId,
      step_count         as StepCount,
      approval_step      as ApprovalStep,
      approval_step_desc as ApprovalStepDesc,
      approver_email     as ApproverEmail,
      current_status     as CurrentStatus,
      current_owner      as CurrentOwner,
      currentownerdesig  as Currentownerdesig,
      organization_field as OrganizationField,
      approver_comments  as ApproverComments,
      decision_outcome   as DecisionOutcome,
      submission_date    as SubmissionDate,
      @Semantics.user.createdBy: true
      created_by         as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at         as CreatedAt,

      _SrvRequest
}
