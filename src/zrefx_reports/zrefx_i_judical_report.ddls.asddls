@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Judical Rulling Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_JUDICAL_REPORT
  as select from zrefx_jrr_req

  //  composition [0..*] of ZREFX_I_JRR_REINFO  as _ReInfo
  //  composition [0..*] of ZREFX_I_JRR_ATT     as _Attachments
  //  composition [0..*] of ZREFX_I_JRR_WF      as _WorkflowInfo
  //  composition [0..*] of ZREFX_I_JRR_TSKATT  as _TaskAttachments
  //  composition [0..*] of ZREFX_I_JRR_REM     as _Reminders

  association [1..1] to ZREFX_DOV_CITY      as _City        on  $projection.City = _City.Value
                                                            and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS    as _Status      on  $projection.Statuscode = _Status.Value
                                                            and _Status.language       = $session.system_language
  association [0..1] to ZREFX_I_JRR_CAT     as _RulingCat   on  $projection.RulingCategory = _RulingCat.RulingCat
  association [0..1] to ZREFX_I_JRR_PRIO    as _Priority    on  $projection.Priority = _Priority.Priority
  association [0..1] to ZREFX_I_JRR_CSTAT   as _CaseStatus  on  $projection.CaseStatus = _CaseStatus.CaseStatus
  association [0..1] to ZREFX_I_JRR_OUTCOME as _CaseOutcome on  $projection.CaseOutcome = _CaseOutcome.CaseOutcome
  association [0..1] to ZREFX_I_JRR_SETTLE  as _LossSettle  on  $projection.LossSettlementType = _LossSettle.SettleType
  association [0..1] to ZREFX_I_JRR_CLMTYP  as _ClaimType   on  $projection.ClaimType = _ClaimType.ClaimType
{
  key request_id              as RequestId,

      statuscode              as Statuscode,
      _Status.Description     as Status,
      request_date            as RequestDate,
      on_behalf_flag          as OnBehalfFlag,

      // Section 1: Requestor
      initiator_id            as InitiatorId,
      initiator_full_name     as InitiatorFullName,
      initiator_full_name_ar  as InitiatorFullNameAr,
      initiator_email         as InitiatorEmail,
      initiator_contact       as InitiatorContact,
      initiator_dept          as InitiatorDept,
      initiator_org_code      as InitiatorOrgCode,
      initiator_org_txt       as InitiatorOrgTxt,
      initiator_org_txt_ar    as InitiatorOrgTxtAr,
      legal_emp               as LegalEmp,
      legal_org_code          as LegalOrgCode,

      // Section 2: Judicial Ruling Information
      ruling_number           as RulingNumber,
      court_case_number       as CourtCaseNumber,
      court_name              as CourtName,
      ruling_category         as RulingCategory,
      case_filing_date        as CaseFilingDate,
      plaintiff_name          as PlaintiffName,
      enforcement_order_date  as EnforcementOrderDate,
      defendant_name          as DefendantName,
      priority                as Priority,
      case_status             as CaseStatus,
      national_id             as NationalId,
      prosecutor              as Prosecutor,

      // Section 3: Case Details
      case_title_en           as CaseTitleEn,
      case_title_ar           as CaseTitleAr,
      case_summary            as CaseSummary,
      legal_request           as LegalRequest,
      claim_type              as ClaimType,
      additional_comments     as AdditionalComments,

      // Section 4: Property Information
      city                    as City,
     _City.City                    as CityDescription,
      municipality            as Municipality,
      district                as District,
      property_ref_no         as PropertyRefNo,
      title_deed_no           as TitleDeedNo,
      property_area_sqm       as PropertyAreaSqm,
      affected_area_sqm       as AffectedAreaSqm,
      search_location         as SearchLocation,
      location_desc           as LocationDesc,
      gis_coordinates         as GisCoordinates,

      // Section 6: Court Dates
      next_hearing_date       as NextHearingDate,
      legal_response_due_date as LegalResponseDueDate,
      info_required_before    as InfoRequiredBefore,

      // Section 8: Declaration
      decl_info_accurate      as DeclInfoAccurate,
      decl_docs_attached      as DeclDocsAttached,
      decl_budget_approved    as DeclBudgetApproved,
      decl_date               as DeclDate,

      // Task UI - Level 2 & 3
      re_div_orgid            as ReDivOrgid,
      reviewer_id             as ReviewerId,
      reviewer_name_en        as ReviewerNameEn,
      reviewer_name_ar        as ReviewerNameAr,
      reviewer_email          as ReviewerEmail,
      reviewer_pos_id         as ReviewerPosId,
      reviewer_org_id         as ReviewerOrgId,

      // Task UI - Level 4
      case_outcome            as CaseOutcome,
      outcome_remarks         as OutcomeRemarks,
      loss_settlement_type    as LossSettlementType,
      @Semantics.amount.currencyCode: 'Currency'
      fixed_amount            as FixedAmount,
      payment_by_date         as PaymentByDate,
      court_direction         as CourtDirection,
      court_status            as CourtStatus,

      // Task UI - RE_EMP_REV2
      compensation_no         as CompensationNo,
      no_response_flag        as NoResponseFlag,
      ed_request_no           as EdRequestNo,
      @Semantics.amount.currencyCode: 'Currency'
      ed_amount               as EdAmount,
      currency                as Currency,
      ed_source_type          as EdSourceType,

      // Task UI - Level 5
      najis_closure_date      as NajisClosureDate,
      closure_remarks         as ClosureRemarks,

      // Audit
      @Semantics.user.createdBy: true
      created_by              as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at              as CreatedAt,

      /* Compositions & Associations */
      //      _ReInfo,
      //      _Attachments,
      //      _WorkflowInfo,
      //      _TaskAttachments,
      //      _Reminders,
      _City,
      _Status,
      _RulingCat,
      _Priority,
      _CaseStatus,
      _CaseOutcome,
      _LossSettle,
      _ClaimType
}
