@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Request - Projection'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_C_EMD_REQ
  provider contract transactional_query
  as projection on ZREFX_I_EMD_REQ
{
  key RequestId,
      @ObjectModel.text.element: [ 'StatusDescription' ]
      Statuscode,
      @ObjectModel.text.element: ['EmdTypeDesc']
      EmdType,
      RequestDate,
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
      
      JudReqNo,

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

      @Semantics.amount.currencyCode: 'Currency'
      EstimatedProjectCost,
      Currency,

      StationType,
      CapacityMva,
      VoltageKv,
      CableLengthKm,
      WidthMRequested,
      LengthMRequested,
      AreaSqmRequested,
      Requestpurpose,
      Businessjustification,

      @ObjectModel.text.element: [ 'CityDescription' ]
      City,
      OtherCity,

      ConfirmInformation,
      ConfirmEligibility,
      ConsentDate,
      GovtAuthority,
      GisProjectId,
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
      CreatedAt,

      /* Exposed Text Fields for UI5 read operations */
      _EmdType.EmdTypeDesc as EmdTypeDesc,
      _City.City           as CityDescription,
      _Status.Description  as StatusDescription,

      /* Associations */
      _Attachments      : redirected to composition child ZREFX_C_EMD_REQATT,
      _WorkflowInfo     : redirected to composition child ZREFX_C_EMD_WF,

      // New Task UI Associations
      _LandDetails      : redirected to composition child ZREFX_C_EMD_LAND,
      _SiteVisits       : redirected to composition child ZREFX_C_EMD_SV,
      _CommitteeMembers : redirected to composition child ZREFX_C_EMD_CMTEE,
      _TaskAttachments  : redirected to composition child ZREFX_C_EMD_TSKATT,

      _EmdType,
      _City,
      _Status
}
