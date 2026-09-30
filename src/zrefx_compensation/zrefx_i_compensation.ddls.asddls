@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interfasce view for Compensation'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_I_COMPENSATION
  as select from zrefx_compns
  composition [1..*] of ZREFX_I_ATT_COMPNS as _Attachments
  composition [0..*] of ZREFX_I_WF_COMPNS  as _WorkflowInfo
  association     to ZREFX_DOV_CPNCAT        as _CompensationCat on $projection.Compensationcategory = _CompensationCat.Value
  association     to ZREFX_DOV_URGENCY         as _urgency  on $projection.Urgency = _urgency.Value
  association [1] to ZREFX_DOV_CITY        as _City         on $projection.CityCode = _City.Value
  association [1] to ZREFX_DOV_MAIN_DIV    as _MainDiv      on $projection.MainDivision = _MainDiv.Value
  association [1] to ZREFX_DOV_STATUS      as _Status       on $projection.Status = _Status.Value
{

  key compns_id             as CompensationId,
      createddate           as Createddate,
      @ObjectModel.text.association: '_Status'
      status                as Status,
      vendorid              as Vendorid,
      vendorname            as Vendorname,
      vendorname_ar         as VendornameAr,
      vendorcompanyname     as Vendorcompanyname,
      contactpersonname     as Contactpersonname,

      initiatorid           as Initiatorid,
      initiatorfullname     as Initiatorfullname,
      initiatorfullname_ar  as InitiatorFullNameAR,
      contactmobile         as Contactmobile,
      vendoraltnum          as Vendoraltnum,
      vendorregistrationno  as Vendorregistrationno,
      contactemail          as Contactemail,
      national_id           as NationalId,
      cr_number             as CRNumber,
      poa                   as POA,
      location_gis          as LocationGis,
      title_deed_date_h     as TitleDeedDateH,
      title_deed_date_g     as TitleDeedDateG,
      financialimpact       as FinancialImpact,
      heirscertificateno    as HeirScertificateNo,
      iban                  as IBAN,
      dateofissue           as DateOfIssue,
      legalflag             as Legalflag,
      paymentterm           as PaymentTerm,
      budgetcheck           as BudgetCheck,
      @ObjectModel.text.association: '_CompensationCat'
      compnscategory        as Compensationcategory,
      _CompensationCat.Description as CompensationcategoryDesc,
      sourcechannel         as Sourcechannel,
      compnstype            as Compensationtype,
      urgency               as Urgency,
      referencetype         as Referencetype,
      referenceid           as Referenceid,
      landid                as Landid,
      contractnumber        as Contractnumber,
      leasenumber           as Leasenumber,
      projectid             as Projectid,
      projectname           as Projectname,
      compnsreferenceno     as Compensationreferenceno,
      region                as Region,
      @ObjectModel.text.association: '_City'
      city                  as CityCode,
      othercity             as OtherCity,
      //      @ObjectModel.text.association: '_MainDiv'
      maindivision          as MainDivision,
      //      @ObjectModel.text.association: '_SubDiv'
      titledeedno           as Titledeedno,
      compnssubject         as Compnssubject,
      incidentdate          as Incidentdate,
      requestedpaymentdate  as Requestedpaymentdate,
      detaileddescription   as Detaileddescription,
      compnsamount          as Compensationamount,
      confirminformation    as Confirminformation,
      consentdate           as Consentdate,
      requestoremail        as RequestorEmail,
      @Semantics.user.createdBy: true
      createdby             as CreatedBy,
      lastchangedat         as Lastchangedat,
      locallastchangedat    as Locallastchangedat,
      _Attachments,
      _CompensationCat,
      _urgency,
      _WorkflowInfo,
      _City,
      _Status,
      _MainDiv
}
