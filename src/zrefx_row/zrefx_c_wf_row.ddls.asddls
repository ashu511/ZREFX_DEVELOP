@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow projuction view for ROW'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZREFX_C_WF_ROW
  as projection on ZREFX_I_WF_ROW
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
      Region,
      SubmissionDate,
      //    SubmissionToDate,
      DecisionOutcome,
      /* Associations */

      _RowWorkflow : redirected to parent ZREFX_C_ROW_REQUEST
}
