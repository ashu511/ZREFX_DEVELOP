@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Claims Workflow Tracking Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_CLAIMS_WF_TRACK_REPORT
  as select from    zrefx_claims                as _Claims
  //  as select from ZREFX_I_COMP_WF_ALL_STEPS
  //  association to zrefx_complaint as _Complaints on $projection.ComplaintId = _Complaints.complaint_id
    left outer join ZREFX_I_CLAIMS_WF_ALL_STEPS as _WF on _Claims.claim_id = _WF.ClaimId
  association [1] to ZREFX_DOV_STATUS   as _Status   on $projection.statuscode = _Status.Value
  association [1] to ZREFX_DOV_CITY     as _City     on $projection.CityCode = _City.Value
  association [1] to ZREFX_DOV_CLAIMCAT as _ClaimCat on $projection.Claimcategory = _ClaimCat.Value
{

  key _Claims.claim_id             as ClaimId,

      _Claims.createddate          as Createddate,
      _Claims.status               as statuscode,
      _Claims.vendorid             as Vendorid,
      _Claims.vendorname           as Vendorname,
      _Claims.vendorcompanyname    as Vendorcompanyname,
      _Claims.contactpersonname    as Contactpersonname,
      _Claims.contactmobile        as Contactmobile,
      _Claims.vendorregistrationno as Vendorregistrationno,
      _Claims.contactemail         as Contactemail,
      _Claims.national_id          as NationalId,
      _Claims.cr_number            as CrNumber,
      _Claims.poa                  as Poa,
      _Claims.location_gis         as LocationGis,
      _Claims.title_deed_date_h    as TitleDeedDateH,
      _Claims.title_deed_date_g    as TitleDeedDateG,
      _Claims.legalflag            as Legalflag,
      _Claims.paymentterm          as Paymentterm,
      _Claims.budgetcheck          as Budgetcheck,
      _Claims.vendoraddress        as Vendoraddress,
      _Claims.vendoraltnum         as Vendoraltnum,
      _Claims.claimcategory        as Claimcategory,
      _Claims.sourcechannel        as Sourcechannel,
      _Claims.claimtype            as Claimtype,
      _Claims.urgency              as Urgency,
      _Claims.referencetype        as Referencetype,
      _Claims.referenceid          as Referenceid,
      _Claims.landid               as Landid,
      _Claims.contractnumber       as Contractnumber,
      _Claims.leasenumber          as Leasenumber,
      _Claims.projectid            as Projectid,
      _Claims.projectname          as Projectname,
      _Claims.claimreferenceno     as Claimreferenceno,
      _Claims.region               as Region,
      _Claims.city                 as CityCode,
      _City.City                   as City,
      _Status.Description          as Status,
      _Claims.othercity            as Othercity,
      _Claims.maindivision         as Maindivision,
      _Claims.titledeedno          as Titledeedno,
      _Claims.claimsubject         as Claimsubject,
      _Claims.incidentdate         as Incidentdate,
      _Claims.requestedpaymentdate as Requestedpaymentdate,
      _Claims.detaileddescription  as Detaileddescription,
      _Claims.claimamount          as Claimamount,
      _Claims.confirminformation   as Confirminformation,
      _Claims.consentdate          as Consentdate,
      _Claims.requestoremail       as Requestoremail,
      _Claims.createdby            as Createdby,
      _Claims.lastchangedat        as Lastchangedat,
      _Claims.locallastchangedat   as Locallastchangedat,
      _WF.WfInstanceId,
      _WF.Stepcount,
      _WF.Approvalstep,
      _WF.Approvalstepdesc,
      _WF.ApproverEmail,
      _WF.CurrentStatus,
      //      _WF. CurrentOwner,
      _WF.CurrentOwnerDesig,
      _WF.OrganizationField,
      _WF.Comments,
      _WF.DaysOpen,
      _WF.SlaStatus,
      _WF.SubmissionFromDate,
      _WF.SubmissionToDate





}
