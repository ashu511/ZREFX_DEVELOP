@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Compensation Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_COMPENSATION_RPT
  as select from    zrefx_compns         as _Comp
  //as select from    ZREFX_I_COMPENSATION as _Comp


  //    left outer join ZREFX_I_WF_COMPNS_MAX as MaxWF on _Comp.compns_id = MaxWF.CompensationId
  //
  //  //left outer join ZREFX_I_WF_COMPNS as WF
  //    left outer join ZREFX_I_WF_COMPNS_RPT as WF    on  WF.CompensationId = MaxWF.CompensationId
  //                                                   and WF.StepCount      = MaxWF.StepCount
  // association[1] to ZREFX_WF_COMPNS_JOIN as WF on $projection.CompensationId = WF.CompensationId

    left outer join ZREFX_WF_COMPNS_JOIN as WF on _Comp.compns_id = WF.CompensationId
  association [1] to ZREFX_DOV_STATUS as _Status on $projection.Status = _Status.Value
  association [1] to ZREFX_DOV_CITY   as _City       on $projection.CityCode = _City.Value
   association[1]     to ZREFX_DOV_CPNCAT        as _CompensationCat on $projection.Compnscategory = _CompensationCat.Value
{
  key _Comp.compns_id            as CompensationId,
      _Comp.createddate          as Createddate,
      _Comp.status               as Status,

      _Status.Description        as StatusDescription,
      _Comp.vendorid             as Vendorid,
      _Comp.vendorname           as Vendorname,
      _Comp.vendorname_ar        as VendornameAr,
      _Comp.vendorcompanyname    as Vendorcompanyname,
      _Comp.contactpersonname    as Contactpersonname,
      _Comp.contactmobile        as Contactmobile,
      _Comp.initiatorid          as Initiatorid,
      _Comp.initiatorfullname    as Initiatorfullname,
      _Comp.initiatorfullname_ar as InitiatorfullnameAr,
      _Comp.heirscertificateno   as Heirscertificateno,
      _Comp.iban                 as Iban,
      _Comp.vendorregistrationno as Vendorregistrationno,
      _Comp.contactemail         as Contactemail,
      _Comp.national_id          as NationalId,
      _Comp.cr_number            as CrNumber,
      _Comp.poa                  as Poa,
      _Comp.location_gis         as LocationGis,
      _Comp.title_deed_date_h    as TitleDeedDateH,
      _Comp.title_deed_date_g    as TitleDeedDateG,
      _Comp.financialimpact      as Financialimpact,
      _Comp.legalflag            as Legalflag,
      _Comp.paymentterm          as Paymentterm,
      _Comp.budgetcheck          as Budgetcheck,
      //      _Comp.vend        as Vendoraddress,
      _Comp.vendoraltnum         as Vendoraltnum,
      _Comp.compnscategory       as Compnscategory,
      _CompensationCat.Description as CompensationCatDes,
      _Comp.sourcechannel        as Sourcechannel,
      _Comp.compnstype           as Compnstype,
      _Comp.urgency              as Urgency,
      //      _Comp._urgency.Description         as UrgencyDescription,
      _Comp.referencetype        as Referencetype,
      _Comp.referenceid          as Referenceid,
      _Comp.landid               as Landid,
      _Comp.contractnumber       as Contractnumber,
      _Comp.leasenumber          as Leasenumber,
      _Comp.projectid            as Projectid,
      _Comp.projectname          as Projectname,
      _Comp.compnsreferenceno    as Compnsreferenceno,


      _Comp.city                 as CityCode,
       _City.City                as CityDescription,
      _Comp.othercity            as Othercity,
      _Comp.maindivision         as Maindivision,
      _Comp.titledeedno          as Titledeedno,
      _Comp.compnssubject        as Compnssubject,
      _Comp.incidentdate         as Incidentdate,
      _Comp.requestedpaymentdate as Requestedpaymentdate,
      _Comp.detaileddescription  as Detaileddescription,
      _Comp.compnsamount         as Compnsamount,
      _Comp.confirminformation   as Confirminformation,
      _Comp.consentdate          as Consentdate,
      _Comp.requestoremail       as Requestoremail,
      _Comp.dateofissue          as Dateofissue,
      _Comp.createdby            as Createdby,
      _Comp.lastchangedat        as Lastchangedat,
      _Comp.locallastchangedat   as Locallastchangedat,

      WF.StepCount               as StepCount,
      WF.ApprovalStep            as ApprovalStep,
      WF.ApprovalStepDesc        as ApprovalStepDesc,
      WF.ApproverEmail           as ApproverEmail,
      WF.CurrentStatus           as CurrentStatus,
      WF.CurrentOwner            as CurrentOwner,
      WF.CurrentOwnerDesig       as CurrentOwnerDesig,
      WF.OrganizationField       as OrganizationField,
      WF.Comments                as Comments,
      WF.SubmissionFromDate      as SubmissionFromDate,
      WF.SubmissionToDate        as SubmissionToDate,
      WF.DecisionOutcome         as DecisionOutcome,
      WF.SlaStatus               as SlaStatus,
      WF.DaysOpen                as DaysOpen,
      WF.SettlementStatus        as SettlementStatus,
      WF.PostingFromDate         as PostingFromDate,
      WF.PostingToDate           as PostingToDate,
      WF.PaymentStatus           as PaymentStatus,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      WF.ApprovedAmount          as ApprovedAmount,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      WF.PostedAmount            as PostedAmount,

      WF.CurrencyCode            as CurrencyCode,
      WF.AccountDocNo            as AccountDocNo,
      WF.PaymentDate             as PaymentDate,
      WF.AgingFromDate           as AgingFromDate,
      WF.AgingToDate             as AgingToDate,
      WF.EscalationFlag          as EscalationFlag,
      _Status,
      _City,
      _CompensationCat 



}
