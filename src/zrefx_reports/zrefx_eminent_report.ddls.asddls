@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_EMINENT_REPORT
  as select from ZREFX_I_EMD_REQ
  association [1..1] to ZREFX_I_EMD_TYPE as _EmdType on  $projection.EmdType = _EmdType.EmdType
                                                     and _EmdType.Language   = $session.system_language
  association [1..1] to ZREFX_DOV_CITY   as _City    on  $projection.City = _City.Value
                                                     and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS as _Status  on  $projection.Statuscode = _Status.Value
                                                     and _Status.language       = $session.system_language
{
  key RequestId,
      Statuscode,
      RequestDate,
      EmdType,
      _EmdType.EmdTypeDesc,
      NoSuitableLand,
      ProposalRejected,
      WbsProjectNo,
      StageGateProjectNo,
      SeReqNo,
      SeReqStatus,
      SeRejReason,
      GovReqNo,
      GovReqStatus,
      GovRejReason,
      RowReqNo,
      RowReqStatus,
      RowRejReason,
      Remarks,
      ReqOrgCode,
      ReqOrgDesc,
      ProjectName,
      ProjectNameAr,
      ProjectStartDate,
      ProjectEndDate,
      HijriStartDate,
      HijriEndDate,
      PlannedCompletionDate,
      ActualCompletionDate,
      ProjectBudgetYear,
      ProjectApprovalYear,
      _Status.Description as StatusDescription,
      //EstimatedProjectCost,
      Currency,
      StationType,
      CapacityMva,
      VoltageKv,
      CableLengthKm,
      WidthMRequested,
      LengthMRequested,
      AreaSqmRequested,
      GisProjectId,
      Requestpurpose,
      Businessjustification,
      City,
      _City.City as Citytext,
      OtherCity,
      ConfirmInformation,
      ConfirmEligibility,
      ConsentDate,
      GovtAuthority,
      GisLocation,
      REDivOrg,
      REDivOrgText,
      REDivOrgTextAr,
      RootInitiatorId,
      RootInitiatorOrg,
      InitiatorId,
      InitiatorOrganization,
      InitiatorOrgTxt,
      InitiatorOrgTxtAr,
      InitiatorFullName,
      InitiatorFullNameAr,
      EmployeeNumber,
      EmailAddress,
      ContactNumber,
      CreatedBy,
      CreatedAt

}
