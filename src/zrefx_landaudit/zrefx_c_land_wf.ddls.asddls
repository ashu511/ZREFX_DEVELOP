@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Workflow Log Consumption View'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_LAND_WF
  as projection on ZREFX_I_LAND_WF
{
  key LandAuditId,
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
      /* Associations */
      _LandAudit : redirected to parent ZREFX_C_LANDAUDIT
      
}
