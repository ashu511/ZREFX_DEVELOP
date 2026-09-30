@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow Tracking Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_COMP_WF_TRACK
  as select from    zrefx_complaint           as _Complaints
  //  as select from ZREFX_I_COMP_WF_ALL_STEPS
  //  association to zrefx_complaint as _Complaints on $projection.ComplaintId = _Complaints.complaint_id
    left outer join ZREFX_I_COMP_WF_ALL_STEPS as WF on _Complaints.complaint_id = WF.complaint_id
  association [1] to ZREFX_DOV_STATUS  as _Status  on $projection.StatusCode = _Status.Value
  association [1] to ZREFX_DOV_CITY    as _City    on $projection.CityCode = _City.Value
  association [1] to ZREFX_DOV_COMPCAT as _CompCat on $projection.Complaintcategory = _CompCat.Value
{

  key _Complaints.complaint_id         as ComplaintId,
      _Complaints.createddate          as Createddate,
      _Complaints.status               as StatusCode,
      _Complaints.vendorid             as Vendorid,
      _Complaints.vendorname           as Vendorname,
      _Complaints.vendorcompanyname    as Vendorcompanyname,
      _Complaints.contactpersonname    as Contactpersonname,
      _Complaints.contactmobile        as Contactmobile,
      _Complaints.vendorregistrationno as Vendorregistrationno,
      _Complaints.contactemail         as Contactemail,
      _Complaints.national_id          as NationalId,
      _Complaints.cr_number            as CrNumber,
      _Complaints.poa                  as Poa,
      _Complaints.location_gis         as LocationGis,
      _Complaints.title_deed_date_h    as TitleDeedDateH,
      _Complaints.title_deed_date_g    as TitleDeedDateG,
      _Complaints.legalflag            as Legalflag,
      _Complaints.vendoraddress        as Vendoraddress,
      _Complaints.vendoraltnum         as Vendoraltnum,
      _Complaints.complaintcategory    as Complaintcategory,
      _Complaints.sourcechannel        as Sourcechannel,
      _Complaints.complainttype        as Complainttype,
      _Complaints.urgency              as Urgency,
      _Complaints.referencetype        as Referencetype,
      _Complaints.referenceid          as Referenceid,
      _Complaints.landid               as Landid,
      _Complaints.titledeedno          as Titledeedno,
      _Complaints.projectid            as Projectid,
      _Complaints.projectname          as Projectname,
      _Complaints.claimreferenceno     as Claimreferenceno,
      _Complaints.region               as Region,
      _Complaints.city                 as CityCode,
      _City.City                       as City,
      _Status.Description              as Status,
      _Complaints.othercity            as Othercity,
      _Complaints.maindivision         as Maindivision,
      _Complaints.maindivdescription   as Maindivdescription,
      _Complaints.subject              as Subject,
      _Complaints.incidentdate         as Incidentdate,
      _Complaints.requestedoutcome     as Requestedoutcome,
      _Complaints.detaileddescription  as Detaileddescription,
      _Complaints.financialimpact      as Financialimpact,
      _Complaints.confirminformation   as Confirminformation,
      _Complaints.requestoremail       as Requestoremail,
      _Complaints.consentdate          as Consentdate,
      _Complaints.createdby            as Createdby,
      _Complaints.lastchangedat        as Lastchangedat,
      _Complaints.locallastchangedat   as Locallastchangedat,
      WF.WfInstanceId,
      WF.Stepcount,
      WF.Approvalstep,
      WF.Approvalstepdesc,
      WF.ApproverEmail,
      WF.CurrentStatus,
      WF.CurrentOwner,
      WF.CurrentOwnerDesig,
      WF.OrganizationField,
      WF.Comments,
      WF.DaysOpen,
      WF.SlaStatus,
      WF.SubmissionFromDate,
      WF.SubmissionToDate,
      WF.EscalationTriggered,
      WF.AuthorityLevel,
      WF.DaysPending,
      WF.EscalationDate,
      WF.LegalInvolvement,
      WF.DecisionOutcome,
      WF.LegalReviewReq,
      WF.LegalDecision,
      WF.FinalDecision,
      WF.ClosureDate



}
