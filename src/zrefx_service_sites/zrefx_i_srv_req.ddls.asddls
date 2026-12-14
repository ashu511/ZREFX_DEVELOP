@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Request - Interface View'
define root view entity ZREFX_I_SRV_REQ
  as select from zrefx_srv_req
  composition [0..*] of ZREFX_I_SRV_ATT     as _Attachments
  composition [0..*] of ZREFX_I_SRV_WF      as _WorkflowInfo
  composition [0..*] of ZREFX_I_SRV_LAND    as _LandDetails
  composition [0..*] of ZREFX_I_SRV_SV      as _SiteVisits
  composition [0..*] of ZREFX_I_SRV_CMTEE   as _CommitteeMembers
  composition [0..*] of ZREFX_I_SRV_TSKATT  as _TaskAttachments
  composition [0..*] of ZREFX_I_SRV_FACCMP  as _FacComponents

  association [1..1] to ZREFX_DOV_CITY      as _City   on  $projection.City = _City.Value
                                                       and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS    as _Status on  $projection.Statuscode = _Status.Value
                                                       and _Status.language       = $session.system_language
  //  association [1..1] to ZREFX_I_SRV_FAC_COMP as _FacComp on  $projection.FacComponent = _FacComp.FacComp
  //                                                         and _FacComp.Language        = $session.system_language
  association [1..1] to ZREFX_I_SRV_BLD_TYP as _BldTyp on  $projection.BuildingType = _BldTyp.BldTyp
                                                       and _BldTyp.Language         = $session.system_language
{
  key request_id             as RequestId,
      statuscode             as Statuscode,
      requestdate            as RequestDate,

      initiator_id           as InitiatorId,
      initiator_full_name    as InitiatorFullName,
      initiatorfullname_ar   as InitiatorFullNameAr,
      initiator_email        as InitiatorEmail,
      initiator_contact      as InitiatorContact,
      initiator_dept         as InitiatorDept,
      initiator_org_code     as InitiatorOrgCode,
      initiator_org_txt      as InitiatorOrgTxt,
      initiator_org_txt_ar   as InitiatorOrgTxtAr,

      same_as_requestor      as SameAsRequestor,
      beneficiary_bl         as BeneficiaryBl,
      beneficiary_dept       as BeneficiaryDept,
      requesting_sector      as RequestingSector,
      beneficiary_email      as BeneficiaryEmail,

      project_name_en        as ProjectNameEn,
      project_name_ar        as ProjectNameAr,
      request_purpose        as RequestPurpose,
      business_justification as BusinessJustification,
      additional_comments    as AdditionalComments,

      project_start_date     as ProjectStartDate,
      project_end_date       as ProjectEndDate,
      target_occupancy_date  as TargetOccupancyDate,
      @Semantics.amount.currencyCode: 'Currency'
      estimated_budget       as EstimatedBudget,
      currency               as Currency,
      budget_year            as BudgetYear,

      req_land_area_sqm      as ReqLandAreaSqm,
      req_builtup_area_sqm   as ReqBuiltupAreaSqm,
      no_of_floors           as NoOfFloors,
      future_exp_area_sqm    as FutureExpAreaSqm,
      building_type          as BuildingType,

      total_occupancy_cap    as TotalOccupancyCap,
      current_employees      as CurrentEmployees,
      planned_emp_5yr        as PlannedEmp5yr,
      employee_parking       as EmployeeParking,
      visitor_parking        as VisitorParking,
      executive_parking      as ExecutiveParking,
      accessible_parking     as AccessibleParking,
      bus_parking            as BusParking,
      loading_bays           as LoadingBays,

      //      fac_component          as FacComponent,
      //      fac_other_desc         as FacOtherDesc,

      gis_project_id         as GisProjectId,
      gis_location           as GisLocation,
      city                   as City,
      othercity              as Othercity,
      nearest_landmark       as NearestLandmark,

      decl_info_accurate     as DeclInfoAccurate,
      decl_date              as DeclDate,
      decl_budget_approved   as DeclBudgetApproved,
      decl_docs_attached     as DeclDocsAttached,

      re_div_orgid           as ReDivOrgid,
      reviewer_id            as ReviewerId,
      reviewer_name_en       as ReviewerNameEn,
      reviewer_name_ar       as ReviewerNameAr,
      reviewer_email         as ReviewerEmail,
      reviewer_pos_id        as ReviewerPosId,
      reviewer_org_id        as ReviewerOrgId,
      focal_id               as FocalId,
      focal_name_en          as FocalNameEn,
      focal_name_ar          as FocalNameAr,
      focal_email            as FocalEmail,
      focal_pos_id           as FocalPosId,
      focal_org_id           as FocalOrgId,
      focal_ack_flag         as FocalAckFlag,
      lease_in_contract_no   as LeaseInContractNo,
      lease_in_start_date    as LeaseInStartDate,
      lease_in_end_date      as LeaseInEndDate,
      @Semantics.amount.currencyCode: 'Currency'
      lease_in_amount        as LeaseInAmount,

      @Semantics.user.createdBy: true
      created_by             as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at             as CreatedAt,

      _Attachments,
      _WorkflowInfo,
      _LandDetails,
      _SiteVisits,
      _CommitteeMembers,
      _TaskAttachments,
      _FacComponents,

      _City,
      _Status,
      //      _FacComp,
      _BldTyp
}
