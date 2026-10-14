@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Workflow Log View'
define view entity ZREFX_I_LAND_WF 
  as select from zrefx_wf_lnd

  association to parent ZREFX_I_LANDAUDIT as _LandAudit on $projection.LandAuditId = _LandAudit.LandAuditId

{
  key zrefx_wf_lnd.land_audit_id      as LandAuditId,
  key zrefx_wf_lnd.log_uuid           as LogUuid,
      zrefx_wf_lnd.wf_instance_id     as WfInstanceId,
      zrefx_wf_lnd.stepcount          as Stepcount,
      zrefx_wf_lnd.approvalstep       as Approvalstep,
      zrefx_wf_lnd.approvalstepdesc   as Approvalstepdesc,
      zrefx_wf_lnd.approver_email     as ApproverEmail,
      zrefx_wf_lnd.current_status     as CurrentStatus,
      zrefx_wf_lnd.current_owner      as CurrentOwner,
      zrefx_wf_lnd.currentownerdesig  as Currentownerdesig,
      zrefx_wf_lnd.organization_field as OrganizationField,
      zrefx_wf_lnd.comments           as Comments,
      zrefx_wf_lnd.submissiondate     as Submissiondate,
      zrefx_wf_lnd.decision_outcome   as DecisionOutcome,
      _LandAudit
}
