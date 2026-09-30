@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Compensation Report'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define root view entity ZREFX_C_COMPENSATION_RPT

  provider contract transactional_query
  as projection on ZREFX_I_COMPENSATION_RPT

  //as select from ZREFX_I_COMPENSATION_RPT

{

  key CompensationId,
      Createddate,
      @ObjectModel.text.element: ['StatusDescription']
      Status,
      StatusDescription,
      Vendorid,
      Vendorname,
      VendornameAr,
      Vendorcompanyname,
      Contactpersonname,
      Contactmobile,
      Initiatorid,
      Initiatorfullname,
      InitiatorfullnameAr,
      Heirscertificateno,
      Iban,
      //    Vendorregistrationno,
      Contactemail,
      NationalId,
      CrNumber,
      Poa,
      LocationGis,
      TitleDeedDateH,
      TitleDeedDateG,
      Financialimpact,
      //    Legalflag,
      //    Paymentterm,
      //    Budgetcheck,
      //    Vendoraddress,
      //    Vendoraltnum,
      @ObjectModel.text.element: ['CompensationCatDes']
      Compnscategory,
      CompensationCatDes,
      //    Sourcechannel,
      //    Compnstype,
      //    Urgency,
      //    UrgencyDescription,
      //    Referencetype,
      Referenceid,
      //    Landid,
      //    Contractnumber,
      //    Leasenumber,
      //    Projectid,
      Projectname,
      //    Compnsreferenceno,
      @ObjectModel.text.element: ['CityDescription']
      CityCode,
      CityDescription,
      //    Othercity,
      //    Maindivision,
      Titledeedno,
      //    Compnssubject,
      //    Incidentdate,
      //    Requestedpaymentdate,
      Detaileddescription,
      //    Compnsamount,
      //    Confirminformation,
      Consentdate,
      //    Requestoremail,
      Dateofissue,
      //    Createdby,
      //    Lastchangedat,
      //    Locallastchangedat,

      //    StepCount,
      //    ApprovalStep,
      ApprovalStepDesc,
      ApproverEmail,
      CurrentStatus,
      CurrentOwner,
      //    CurrentOwnerDesig,
      //    OrganizationField,
      Comments
      //    SubmissionFromDate,
      //    SubmissionToDate,
      //    DecisionOutcome,
      //    SlaStatus,
      //    DaysOpen,
      //    SettlementStatus,
      //    PostingFromDate,
      //    PostingToDate,
      //    PaymentStatus,
      //    @Semantics.amount.currencyCode : 'CurrencyCode'
      //    ApprovedAmount,
      //    @Semantics.amount.currencyCode : 'CurrencyCode'
      //    PostedAmount,
      //    CurrencyCode,
      //    AccountDocNo,
      //    PaymentDate,
      //    AgingFromDate,
      //    AgingToDate,
      //    EscalationFlag

}
