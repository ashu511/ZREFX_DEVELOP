@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Attachments - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_WF
  as projection on ZREFX_I_EMD_WF
{
  key RequestId,
  key LogUuid,
      WfInstanceId,
      StepCount,
      Approvalstep,
      Approvalstepdesc,
      ApproverEmail,
      CurrentStatus,
      CurrentOwner,
      Currentownerdesig,
      OrganizationField,
      Comments,
      DecisionOutcome,
      SubmissionDate,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _EmdRequest : redirected to parent ZREFX_C_EMD_REQ

}
