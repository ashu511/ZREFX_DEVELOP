@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Complaints Report Projection'
@Metadata.allowExtensions: true
define root view entity ZREFX_C_COMP_RPT
  as select from ZREFX_I_COMP_RPT
{

  key ComplaintId,
      Createddate,
      StatusCode,
      Vendorid,
      Vendorname,
      Vendorcompanyname,
      Contactpersonname,
      Contactmobile,
      Vendorregistrationno,
      Contactemail,
      NationalId,
      CrNumber,
      Poa,
      LocationGis,
      TitleDeedDateH,
      TitleDeedDateG,
      Legalflag,
      Vendoraddress,
      Vendoraltnum,
      Complaintcategory,
      Sourcechannel,
      Complainttype,
      Urgency,
      Referencetype,
      Referenceid,
      Landid,
      Titledeedno,
      Projectid,
      Projectname,
      Claimreferenceno,
      Region,
      CityCode,
      City,
      Status,
      Othercity,
      Maindivision,
      Maindivdescription,
      Subject,
      Incidentdate,
      Requestedoutcome,
      Detaileddescription,
      Financialimpact,
      Confirminformation,
      Requestoremail,
      Consentdate,
      Createdby,
      Lastchangedat,
      Locallastchangedat


}
