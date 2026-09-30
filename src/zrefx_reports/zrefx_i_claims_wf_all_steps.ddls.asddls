@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'WF All steps'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_CLAIMS_WF_ALL_STEPS

  as select from zrefx_wf_clm       as _WF
    inner join   ZREFX_I_WF_CLM_MAX as _MaxStep on  _WF.claim_id = _MaxStep.claim_id
                                                 and _WF.stepcount    = _MaxStep.StepCount
  //  association to ZREFX_I_COMPENSATION as _Compensation on $projection.CompensationId = _Compensation.CompensationId
{

  key _WF.claim_id             as ClaimId,
  key _WF.log_uuid             as LogUuid,
  key _MaxStep.claim_id,
      _WF.wf_instance_id       as WfInstanceId,
      _WF.stepcount            as Stepcount,
      _WF.approvalstep         as Approvalstep,
      _WF.approvalstepdesc     as Approvalstepdesc,
      _WF.approver_email       as ApproverEmail,
      _WF.current_status       as CurrentStatus,
      _WF.current_owner        as CurrentOwner,
      _WF.currentownerdesig  as CurrentOwnerDesig,
      _WF.organization_field   as OrganizationField,
      _WF.comments             as Comments,
      _WF.days_open            as DaysOpen,
      _WF.sla_status           as SlaStatus,
      _WF.submission_from_date as SubmissionFromDate,
      _WF.submission_to_date   as SubmissionToDate
   

    



}where _WF.stepcount != 0
