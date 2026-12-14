@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Request'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_EMD_REQ
  as select from zrefx_emd_req
  composition [0..*] of ZREFX_I_EMD_REQATT as _Attachments
  composition [0..*] of ZREFX_I_EMD_WF     as _WorkflowInfo

  composition [0..*] of ZREFX_I_EMD_LAND   as _LandDetails
  composition [0..*] of ZREFX_I_EMD_SV     as _SiteVisits
  composition [0..*] of ZREFX_I_EMD_CMTEE  as _CommitteeMembers
  composition [0..*] of ZREFX_I_EMD_TSKATT as _TaskAttachments

  association [1..1] to ZREFX_I_EMD_TYPE   as _EmdType on  $projection.EmdType = _EmdType.EmdType
                                                       and _EmdType.Language   = $session.system_language
  association [1..1] to ZREFX_DOV_CITY     as _City    on  $projection.City = _City.Value
                                                       and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS   as _Status  on  $projection.Statuscode = _Status.Value
                                                       and _Status.language       = $session.system_language
{
  key request_id              as RequestId,
      statuscode              as Statuscode,
      requestdate             as RequestDate,
      emd_type                as EmdType,
      no_suitable_land        as NoSuitableLand,
      proposal_rejected       as ProposalRejected,
      wbsprojectno            as WbsProjectNo,
      stagegateprojectno      as StageGateProjectNo,

      se_req_no               as SeReqNo,
      se_req_status           as SeReqStatus,
      se_rej_reason           as SeRejReason,

      gov_req_no              as GovReqNo,
      gov_req_status          as GovReqStatus,
      gov_rej_reason          as GovRejReason,

      row_req_no              as RowReqNo,
      row_req_status          as RowReqStatus,
      row_rej_reason          as RowRejReason,
      
      jud_req_no              as JudReqNo,

      remarks                 as Remarks,

      req_org_code            as ReqOrgCode,
      req_org_desc            as ReqOrgDesc,
      project_name            as ProjectName,
      project_name_ar         as ProjectNameAr,
      project_start_date      as ProjectStartDate,
      project_end_date        as ProjectEndDate,
      hijri_start_date        as HijriStartDate,
      hijri_end_date          as HijriEndDate,
      planned_completion_date as PlannedCompletionDate,
      actual_completion_date  as ActualCompletionDate,
      project_budget_year     as ProjectBudgetYear,
      project_approval_year   as ProjectApprovalYear,

      @Semantics.amount.currencyCode: 'Currency'
      estimated_project_cost  as EstimatedProjectCost,
      currency                as Currency,

      station_type            as StationType,
      capacity_mva            as CapacityMva,
      voltage_kv              as VoltageKv,
      cable_length_km         as CableLengthKm,
      width_m_requested       as WidthMRequested,
      length_m_requested      as LengthMRequested,
      area_sqm_requested      as AreaSqmRequested,
      gis_project_id          as GisProjectId,
      request_purpose         as Requestpurpose,
      business_justification  as Businessjustification,
      city                    as City,
      othercity               as OtherCity,

      confirminformation      as ConfirmInformation,
      confirmeligibility      as ConfirmEligibility,
      consentdate             as ConsentDate,
      govtauthority           as GovtAuthority,
      gislocation             as GisLocation,

      re_division_org         as REDivOrg,
      re_division_text        as REDivOrgText,
      re_division_text_ar     as REDivOrgTextAr,

      // Initiator Details
      root_initiatorid        as RootInitiatorId,
      root_initiatororg       as RootInitiatorOrg,
      initiatorid             as InitiatorId,
      initiatororganization   as InitiatorOrganization,
      initiator_org_txt       as InitiatorOrgTxt,
      initiator_org_txt_ar    as InitiatorOrgTxtAr,
      initiatorfullname       as InitiatorFullName,
      initiatorfullname_ar    as InitiatorFullNameAr,
      employeenumber          as EmployeeNumber,
      emailaddress            as EmailAddress,
      contactnumber           as ContactNumber,

      @Semantics.user.createdBy: true
      created_by              as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at              as CreatedAt,

      _Attachments,
      _WorkflowInfo,

      _LandDetails,
      _SiteVisits,
      _CommitteeMembers,
      _TaskAttachments,

      _EmdType,
      _City,
      _Status
}
