@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Workflow - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_SRV_WF
  as projection on ZREFX_I_SRV_WF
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

      /* Associations */
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ

}
