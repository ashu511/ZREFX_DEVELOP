@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Workflow Projection View'
@Metadata.allowExtensions: true
define view entity ZREFX_C_CONF_WF

  as projection on ZREFX_I_CONF_WF
{
  key RequestId,
  key LogUuid,
      WfInstanceId,
      Stepcount,
      Approvalstep,
      Approvalstepdesc,
      ApproverEmail,
      CurrentStatus,
      CurrentOwner,
      Currentownerdesig,
      OrganizationField,
      Comments,
      Submissiondate,
      DecisionOutcome,

      /* Redirected Parent Association */
      _Conflicts : redirected to parent ZREFX_C_CONFLICTS
}
