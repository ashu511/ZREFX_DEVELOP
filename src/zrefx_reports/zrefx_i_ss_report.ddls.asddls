@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service sites Report Root'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_SS_REPORT
  as select from ZREFX_I_SRV_REQ


  association [1..1] to ZREFX_DOV_CITY       as _City    on  $projection.City = _City.Value
                                                         and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS     as _Status  on  $projection.Statuscode = _Status.Value
                                                         and _Status.language       = $session.system_language
//  association [1..1] to ZREFX_I_SRV_FAC_COMP as _FacComp on  $projection.FacComponent = _FacComp.FacComp
//                                                         and _FacComp.Language        = $session.system_language
  association [1..1] to ZREFX_I_SRV_BLD_TYP  as _BldTyp  on  $projection.BuildingType = _BldTyp.BldTyp
                                                         and _BldTyp.Language         = $session.system_language
{
  key ZREFX_I_SRV_REQ.RequestId,
  ZREFX_I_SRV_REQ.Statuscode,
      _Status .Description as Status,
      ZREFX_I_SRV_REQ.RequestDate,
      ZREFX_I_SRV_REQ.InitiatorId,
      ZREFX_I_SRV_REQ.InitiatorFullName,
      ZREFX_I_SRV_REQ.InitiatorFullNameAr,
      ZREFX_I_SRV_REQ.InitiatorEmail,
      ZREFX_I_SRV_REQ.InitiatorContact,
      ZREFX_I_SRV_REQ.InitiatorDept,
      ZREFX_I_SRV_REQ.InitiatorOrgCode,
      ZREFX_I_SRV_REQ.InitiatorOrgTxt,
      ZREFX_I_SRV_REQ.InitiatorOrgTxtAr,
      ZREFX_I_SRV_REQ.SameAsRequestor,
      ZREFX_I_SRV_REQ.BeneficiaryBl,
      ZREFX_I_SRV_REQ.BeneficiaryDept,
      ZREFX_I_SRV_REQ.RequestingSector,
      ZREFX_I_SRV_REQ.BeneficiaryEmail,
      ZREFX_I_SRV_REQ.ProjectNameEn,
      ZREFX_I_SRV_REQ.ProjectNameAr,
      ZREFX_I_SRV_REQ.RequestPurpose,
      ZREFX_I_SRV_REQ.BusinessJustification,
      ZREFX_I_SRV_REQ.AdditionalComments,
      ZREFX_I_SRV_REQ.ProjectStartDate,
      ZREFX_I_SRV_REQ.ProjectEndDate,
      ZREFX_I_SRV_REQ.TargetOccupancyDate,
      @Semantics.amount.currencyCode: 'Currency'
      ZREFX_I_SRV_REQ.EstimatedBudget,
      ZREFX_I_SRV_REQ.Currency,
      ZREFX_I_SRV_REQ.BudgetYear,
      ZREFX_I_SRV_REQ.ReqLandAreaSqm,
      ZREFX_I_SRV_REQ.ReqBuiltupAreaSqm,
      ZREFX_I_SRV_REQ.NoOfFloors,
      ZREFX_I_SRV_REQ.FutureExpAreaSqm,
      ZREFX_I_SRV_REQ.BuildingType,
      ZREFX_I_SRV_REQ.TotalOccupancyCap,
      ZREFX_I_SRV_REQ.CurrentEmployees,
      ZREFX_I_SRV_REQ.PlannedEmp5yr,
      ZREFX_I_SRV_REQ.EmployeeParking,
      ZREFX_I_SRV_REQ.VisitorParking,
      ZREFX_I_SRV_REQ.ExecutiveParking,
      ZREFX_I_SRV_REQ.AccessibleParking,
      ZREFX_I_SRV_REQ.BusParking,
      ZREFX_I_SRV_REQ.LoadingBays,
//      ZREFX_I_SRV_REQ.FacComponent,
//      ZREFX_I_SRV_REQ.FacOtherDesc,
      ZREFX_I_SRV_REQ.GisProjectId,
      ZREFX_I_SRV_REQ.GisLocation,
      ZREFX_I_SRV_REQ.City,
      ZREFX_I_SRV_REQ.Othercity,
      ZREFX_I_SRV_REQ.NearestLandmark,
      ZREFX_I_SRV_REQ.DeclInfoAccurate,
      ZREFX_I_SRV_REQ.DeclDate,
      ZREFX_I_SRV_REQ.DeclBudgetApproved,
      ZREFX_I_SRV_REQ.DeclDocsAttached,
      ZREFX_I_SRV_REQ.ReDivOrgid,
      ZREFX_I_SRV_REQ.ReviewerId,
      ZREFX_I_SRV_REQ.ReviewerNameEn,
      ZREFX_I_SRV_REQ.ReviewerNameAr,
      ZREFX_I_SRV_REQ.ReviewerEmail,
      ZREFX_I_SRV_REQ.ReviewerPosId,
      ZREFX_I_SRV_REQ.ReviewerOrgId,
      ZREFX_I_SRV_REQ.FocalId,
      ZREFX_I_SRV_REQ.FocalNameEn,
      ZREFX_I_SRV_REQ.FocalNameAr,
      ZREFX_I_SRV_REQ.FocalEmail,
      ZREFX_I_SRV_REQ.FocalPosId,
      ZREFX_I_SRV_REQ.FocalOrgId,
      ZREFX_I_SRV_REQ.FocalAckFlag,
      ZREFX_I_SRV_REQ.LeaseInContractNo,
      ZREFX_I_SRV_REQ.LeaseInStartDate,
      ZREFX_I_SRV_REQ.LeaseInEndDate,
      @Semantics.amount.currencyCode: 'Currency'
      ZREFX_I_SRV_REQ.LeaseInAmount,
      ZREFX_I_SRV_REQ.CreatedBy,
      ZREFX_I_SRV_REQ.CreatedAt,
      /* Associations */
      ZREFX_I_SRV_REQ._Attachments,
      ZREFX_I_SRV_REQ._BldTyp,
      ZREFX_I_SRV_REQ._City,
      ZREFX_I_SRV_REQ._CommitteeMembers,
  //    ZREFX_I_SRV_REQ._FacComp,
      ZREFX_I_SRV_REQ._LandDetails,
      ZREFX_I_SRV_REQ._SiteVisits,
      ZREFX_I_SRV_REQ._Status,
      ZREFX_I_SRV_REQ._TaskAttachments,
      ZREFX_I_SRV_REQ._WorkflowInfo
}
