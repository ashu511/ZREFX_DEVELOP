@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings Request - Projection'
@Metadata.allowExtensions: true
define root view entity ZREFX_C_JRR_REQ
  provider contract transactional_query
  as projection on ZREFX_I_JRR_REQ
{
  key RequestId,

      @ObjectModel.text.element: ['StatusDescription']
      Statuscode,
      _Status.Description            as StatusDescription,

      RequestDate,
      OnBehalfFlag,

      InitiatorId,
      InitiatorFullName,
      InitiatorFullNameAr,
      InitiatorEmail,
      InitiatorContact,
      InitiatorDept,
      InitiatorOrgCode,
      InitiatorOrgTxt,
      InitiatorOrgTxtAr,
      LegalEmp,
      LegalOrgCode,

      RulingNumber,
      CourtCaseNumber,
      CourtName,

      @ObjectModel.text.element: ['RulingStatusDesc']
      RulingStatus,
      _RulingStatus.RulingStatusDesc as RulingStatusDesc,

      @ObjectModel.text.element: ['RulingCategoryDesc']
      RulingCategory,
      _RulingCat.RulingCatDesc       as RulingCategoryDesc,

      CaseFilingDate,
      PlaintiffName,
      EnforcementOrderDate,
      DefendantName,

      @ObjectModel.text.element: ['PriorityDesc']
      Priority,
      _Priority.PriorityDesc         as PriorityDesc,

      @ObjectModel.text.element: ['CaseStatusDesc']
      CaseStatus,
      _CaseStatus.CaseStatusDesc     as CaseStatusDesc,

      NationalId,
      Prosecutor,

      CaseTitleEn,
      CaseTitleAr,
      CaseSummary,
      LegalRequest,

      @ObjectModel.text.element: ['ClaimTypeDesc']
      ClaimType,
      _ClaimType.ClaimTypeDesc       as ClaimTypeDesc,
      AdditionalComments,

      @ObjectModel.text.element: ['CityName']
      City,
      _City.City                     as CityName,

      Municipality,
      District,
      PropertyRefNo,
      TitleDeedNo,
      PropertyAreaSqm,
      AffectedAreaSqm,
      SearchLocation,
      LocationDesc,
      GisCoordinates,

      NextHearingDate,
      LegalResponseDueDate,
      InfoRequiredBefore,

      DeclInfoAccurate,
      DeclDocsAttached,
      DeclBudgetApproved,
      DeclDate,

      ReDivOrgid,
      ReviewerId,
      ReviewerNameEn,
      ReviewerNameAr,
      ReviewerEmail,
      ReviewerPosId,
      ReviewerOrgId,

      @ObjectModel.text.element: ['CaseOutcomeDesc']
      CaseOutcome,
      _CaseOutcome.CaseOutcomeDesc   as CaseOutcomeDesc,

      OutcomeRemarks,

      @ObjectModel.text.element: ['LossSettlementTypeDesc']
      LossSettlementType,
      _LossSettle.SettleTypeDesc     as LossSettlementTypeDesc,
      @Semantics.amount.currencyCode: 'Currency'
      FixedAmount,
      PaymentByDate,
      CourtDirection,
      CourtStatus,

      CompensationNo,
      NoResponseFlag,
      EdRequestNo,
      @Semantics.amount.currencyCode: 'Currency'
      EdAmount,
      Currency,
      EdSourceType,

      NajisClosureDate,
      ClosureRemarks,

      CreatedBy,
      CreatedAt,

      /* Compositions & Associations */
      _ReInfo          : redirected to composition child ZREFX_C_JRR_REINFO,
      _Attachments     : redirected to composition child ZREFX_C_JRR_ATT,
      _WorkflowInfo    : redirected to composition child ZREFX_C_JRR_WF,
      _TaskAttachments : redirected to composition child ZREFX_C_JRR_TSKATT,
      _Reminders       : redirected to composition child ZREFX_C_JRR_REM,

      _City,
      _Status,
      _RulingCat,
      _Priority,
      _CaseStatus,
      _CaseOutcome,
      _LossSettle,
      _ClaimType,
      _RulingStatus
}
