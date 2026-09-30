@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Workflow info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_WF
  as select from zrefx_emd_wf
  association to parent ZREFX_I_EMD_REQ as _EmdRequest on $projection.RequestId = _EmdRequest.RequestId
{
  key request_id         as RequestId,
  key log_uuid           as LogUuid,
      wf_instance_id     as WfInstanceId,
      step_count         as StepCount,
      approvalstep       as Approvalstep,
      approvalstepdesc   as Approvalstepdesc,
      approver_email     as ApproverEmail,
      current_status     as CurrentStatus,
      current_owner      as CurrentOwner,
      currentownerdesig  as Currentownerdesig,
      organization_field as OrganizationField,
      comments           as Comments,
      decision_outcome   as DecisionOutcome,
      submission_date    as SubmissionDate,
      @Semantics.user.createdBy: true
      created_by         as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at         as CreatedAt,
      
      _EmdRequest
}
