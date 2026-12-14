@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Workflow Interface View'
define view entity ZREFX_I_CONF_WF
  as select from zrefx_conf_wf as WorkflowLogs
  association to parent ZREFX_I_CONFLICTS as _Conflicts on $projection.RequestId = _Conflicts.RequestId
{
  key request_id            as RequestId,
  key log_uuid              as LogUuid,
      wf_instance_id        as WfInstanceId,
      stepcount             as Stepcount,
      approvalstep          as Approvalstep,
      approvalstepdesc      as Approvalstepdesc,
      approver_email        as ApproverEmail,
      current_status        as CurrentStatus,
      current_owner         as CurrentOwner,
      currentownerdesig     as Currentownerdesig,
      organization_field    as OrganizationField,
      comments              as Comments,
      submissiondate        as Submissiondate,
      decision_outcome      as DecisionOutcome,

      /* Parent Association */
      _Conflicts
}
