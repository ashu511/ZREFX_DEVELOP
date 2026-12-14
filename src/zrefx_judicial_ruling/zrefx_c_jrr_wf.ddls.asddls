@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Workflow Logs Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_JRR_WF
  as projection on ZREFX_I_JRR_WF
{
  key RequestId,
  key LogUuid,
      WfInstanceId,
      StepCount,
      ApprovalStep,
      ApprovalStepDesc,
      ApproverEmail,
      CurrentStatus,
      CurrentOwner,
      Currentownerdesig,
      OrganizationField,
      ApproverComments,
      DecisionOutcome,
      SubmissionDate,
      CreatedBy,
      CreatedAt,

      _JrrRequest : redirected to parent ZREFX_C_JRR_REQ
}
