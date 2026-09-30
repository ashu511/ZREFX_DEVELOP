@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Request'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_EMD_REQ
  as select from zrefx_emd_req
  composition [0..*] of ZREFX_I_EMD_REQATT as _Attachments
  composition [0..*] of ZREFX_I_EMD_WF     as _WorkflowInfo

  association [1..1] to ZREFX_I_EMD_TYPE   as _EmdType on  $projection.EmdType = _EmdType.EmdType
                                                       and _EmdType.Language   = $session.system_language
  association [1..1] to ZREFX_DOV_CITY     as _City    on  $projection.City = _City.Value
                                                       and _City.language   = $session.system_language
  association [1..1] to ZREFX_DOV_STATUS   as _Status  on  $projection.Statuscode = _Status.Value
                                                       and _Status.language       = $session.system_language
{
  key request_id            as RequestId,
      statuscode            as Statuscode,

      emd_type              as EmdType,
      no_suitable_land      as NoSuitableLand,
      proposal_rejected     as ProposalRejected,

      se_req_no             as SeReqNo,
      se_req_status         as SeReqStatus,
      se_rej_reason         as SeRejReason,

      gov_req_no            as GovReqNo,
      gov_req_status        as GovReqStatus,
      gov_rej_reason        as GovRejReason,

      row_req_no            as RowReqNo,
      row_req_status        as RowReqStatus,
      row_rej_reason        as RowRejReason,

      remarks               as Remarks,

      req_org_code          as ReqOrgCode,
      req_org_desc          as ReqOrgDesc,
      project_name          as ProjectName,
      city                  as City,
      othercity             as OtherCity,

      confirminformation    as ConfirmInformation,
      confirmeligibility    as ConfirmEligibility,
      consentdate           as ConsentDate,

      re_business_area_div  as ReBusinessAreaDiv,

      // Initiator Details
      initiatorid           as InitiatorId,
      initiatororganization as InitiatorOrganization,
      initiator_org_txt     as InitiatorOrgTxt,
      initiator_org_txt_ar  as InitiatorOrgTxtAr,
      initiatorfullname     as InitiatorFullName,
      initiatorfullname_ar  as InitiatorFullNameAr,
      employeenumber        as EmployeeNumber,
      emailaddress          as EmailAddress,
      contactnumber         as ContactNumber,

      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,

      _Attachments,
      _WorkflowInfo,
      
      _EmdType,
      _City,
      _Status
}
