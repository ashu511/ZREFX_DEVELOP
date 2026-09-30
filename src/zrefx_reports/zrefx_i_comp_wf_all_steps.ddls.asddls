@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'WF All steps'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_COMP_WF_ALL_STEPS
  as select from zrefx_wf_com        as _WF
    inner join   ZREFX_I_WF_COMP_MAX as _MaxStep on  _WF.complaint_id = _MaxStep.complaint_id
                                                 and _WF.stepcount    = _MaxStep.StepCount
  //  association to ZREFX_I_COMPENSATION as _Compensation on $projection.CompensationId = _Compensation.CompensationId
{

  key _WF.complaint_id         as ComplaintId,
  key _WF.log_uuid             as LogUuid,
  key _MaxStep.complaint_id,
      _WF.wf_instance_id       as WfInstanceId,
      _WF.stepcount            as Stepcount,
      _WF.approvalstep         as Approvalstep,
      _WF.approvalstepdesc     as Approvalstepdesc,
      _WF.approver_email       as ApproverEmail,
      _WF.current_status       as CurrentStatus,
      _WF.current_owner        as CurrentOwner,
      _WF.current_owner_desig  as CurrentOwnerDesig,
      _WF.organization_field   as OrganizationField,
      _WF.comments             as Comments,
      _WF.days_open            as DaysOpen,
      _WF.sla_status           as SlaStatus,
      _WF.submission_from_date as SubmissionFromDate,
      _WF.submission_to_date   as SubmissionToDate,
      _WF.escalation_triggered as EscalationTriggered,
      _WF.authority_level      as AuthorityLevel,
      _WF.days_pending         as DaysPending,
      _WF.escalation_date      as EscalationDate,
      _WF.legal_involvement    as LegalInvolvement,
      _WF.decision_outcome     as DecisionOutcome,
      _WF.legal_review_req     as LegalReviewReq,
      _WF.legal_decision       as LegalDecision,
      _WF.final_decision       as FinalDecision,
      _WF.closure_date         as ClosureDate



}where _WF.stepcount != 0
