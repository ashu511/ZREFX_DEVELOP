@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for Land Request'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.semanticKey: ['RequestId']
define root view entity ZREFX_C_ROW_REQUEST
  provider contract transactional_query
  as projection on ZREFX_I_ROW_REQUEST
{
      @EndUserText.label: 'Request ID'
  key RequestId,

      @EndUserText.label: 'Request Date'
      Requestdate,

      @EndUserText.label: 'Request Type'
      Requesttype,

      @EndUserText.label: 'Request Description'
      Requestdescription,

      @EndUserText.label: 'Request Purpose'
      Requestpurpose,
      @EndUserText.label: 'Initiatorid'
      Initiatorid,
      @EndUserText.label: 'Initiator full name'
      Initiatorfullname,
      @EndUserText.label: 'Initiator organization'
      Initiatororganization,

      @EndUserText.label: 'Initiator organization Text'
      InitiatorOrgTxtEA,
      @EndUserText.label: 'Initiator organization Text'
      InitiatoOrgTxtAR,
      @EndUserText.label: 'Initiator Full Name AR'

      InitiatorFullNameAR,
      @EndUserText.label: 'Employe enumber'
      Employeenumber,
      @EndUserText.label: 'Email address'
      Emailaddress,
      @EndUserText.label: ' Contactnumber'
      Contactnumber,

      @EndUserText.label: 'Business Justification'
      Businessjustification,

      @EndUserText.label: 'Status Code'
      Statuscode,

      //      @EndUserText.label: 'Status'
      //      _StatusText.Description as Status,
      //      _Status._Text.Description as Status,

      @EndUserText.label: 'Current Step'
      Currentstep,

      @EndUserText.label: 'Current Step Changed At'
      Currentstepchangedat,


      @EndUserText.label: 'Digital Signstatus Code'
      DigitalSignstatusCode   as DigitalSignstatusCode,
      @EndUserText.label: 'Digital Signstatus Text'
      DigitalSignstatusText   as DigitalSignstatusText,
      @EndUserText.label: 'SE Land'
      SE_Land                 as SE_Land,
      @EndUserText.label: 'GOV land'
      GOV_Land                as GOV_Land,
      @EndUserText.label: 'Private Land'
      Private_Land            as Private_Land,

      @EndUserText.label: 'Current Processor Role'
      Currentprocessorrole,

      @EndUserText.label: 'Current Processor User'
      Currentprocessoruser,

      @EndUserText.label: 'Priority'
      Priority,

      @EndUserText.label: 'Source Subsidiary'
      Sourcesubsidiary,

      @EndUserText.label: 'Source Department'
      Sourcedepartment,

      @EndUserText.label: 'Requestor'
      Requestor,

      @EndUserText.label: 'Initiated By Role'
      Initiatedbyrole,

      @EndUserText.label: 'Previous Request Number'
      Previousrequestno,

      @EndUserText.label: 'Company Code'
      Companycode,

      @EndUserText.label: 'Business Area'
      Businessarea,

      @EndUserText.label: 'Profit Center'
      Profitcenter,

      @EndUserText.label: 'Cost Center'
      Costcenter,

      @EndUserText.label: 'Project Name (English)'
      Projectname,

      @EndUserText.label: 'Project Name (Arabic)'
      ProjectnameA,

      @EndUserText.label: 'WBS Project Number'
      Wbsprojectno,

      @EndUserText.label: 'Stage Gate Project Number'
      Stagegateprojectno,

      @EndUserText.label: 'External Project Account Number'
      Externalprojectaccountno,

      @EndUserText.label: 'Project Budget Year'
      Projectbudgetyear,

      @EndUserText.label: 'Project Approval Year'
      Projectapprovalyear,

      @EndUserText.label: 'Project Cost (SAR)'
      Projectcostsar,

      @EndUserText.label: 'Estimated Project Cost (SAR)'
      EstimatedProjectCost,

      @EndUserText.label: 'Project Start Date'
      Projectstartdate,

      @EndUserText.label: 'Project End Date'
      Projectenddate,

      @EndUserText.label: 'Hijri Start Date'
      Hijristartdate,

      @EndUserText.label: 'Hijri End Date'
      Hijrienddate,

      @EndUserText.label: 'Planned Completion Date'
      Plancompletiondate,

      @EndUserText.label: 'Actual Completion Date'
      Actualcompletiondate,

      @EndUserText.label: 'Station Type'
      Stationtype,

      @EndUserText.label: 'Voltage (kV)'
      Voltagekv,

      @EndUserText.label: 'Capacity (MVA)'
      Capacitymva,

      @EndUserText.label: 'Cable Length (km)'
      Cablelengthkm,

      @EndUserText.label: 'Facility Type'
      Facilitytype,

      @EndUserText.label: 'Land Category'
      Landcategory,

      @EndUserText.label: 'Requested Width (m)'
      Widthmrequested,

      @EndUserText.label: 'Requested Length (m)'
      Lengthmrequested,

      @EndUserText.label: 'Requested Area (sqm)'
      Areasqmrequested,

      @EndUserText.label: 'GIS Location Link'
      Gislocationlink,

      @EndUserText.label: 'GIS Project ID'
      Gisprojectid,

      @EndUserText.label: 'GIS Drawing'
      Gisdrawing,

      @EndUserText.label: 'Requestor Comments'
      Requestorcomments,

      @EndUserText.label: 'Additional Comments'
      Additionalcomments,

      @EndUserText.label: 'Department'
      Department,

      @EndUserText.label: 'Title'
      Title,

      @EndUserText.label: 'User ID'
      Userid,

      @EndUserText.label: 'User Name'
      Username,

      //      @EndUserText.label: 'Current Step Description'
      //      CurrentStepDesc,

      @EndUserText.label: 'Current Processor Name'
      Currentprocessorname,

      @EndUserText.label: 'Current Processor Department'
      Currentprocessordepartment,

      //      @EndUserText.label: 'Milestone Description'
      //      MileStoneDescription,

      //      @EndUserText.label: 'Milestone'
      //      Milestone,
      @EndUserText.label: 'Site Area'
      Sitearea,
      @EndUserText.label: 'City'
      City,
      @EndUserText.label: 'Other City'
      Othercity,
      @EndUserText.label: 'Region'
      Region,
      @EndUserText.label: 'City Desctiption'
      _City.City              as CityDescription,
      @EndUserText.label: 'Status Text'
      _StatusText.Description as StatusDescription,
      @EndUserText.label: 'Confirm Information'
      ConfirmInformation,
      @EndUserText.label: 'Consent Date'
      ConsentDate,
      Workflowinstanceid,
      //      MilestoneSequence,
      @EndUserText.label: 'Requester Organization'
      RequestorOrg,
      @EndUserText.label: 'Requester Organization Text'
      RequestorOrgText,
      @EndUserText.label: 'Requester Organization Arabic Text'
      RequestorOrgAText,
      @EndUserText.label: 'Realestate Division'
      REDivOrg,
      @EndUserText.label: 'Realestate Division Text'
      REDivOrgText,
      @EndUserText.label: 'Realestate Division Arabic Text'
      REDivOrgAText,
      @EndUserText.label: 'Realestate Reviewer'
      REReviewer,
      @EndUserText.label: 'Realestate Reviewer Email'
      RERevEmail,
      @EndUserText.label: 'Requester Focal '
      REQFocalPoint,
      @EndUserText.label: 'Requester Focal Point Email'
      REQFocalPointEmail,


      @EndUserText.label: 'RE Reviewer Name'
      REReviewerName,

      @EndUserText.label: 'REQ Focal Point Name'
      REQFocalPointName,

      @EndUserText.label: 'REQ Focal Point Contact'
      REQFocalPointContact,

      @EndUserText.label: 'REQ Focal Point Accepted'
      REQFocalAccepted,


      _RequestAttachments : redirected to composition child ZREFX_C_ROW_REQUEST_ATTACHMENT,

      _ROWWorkflowInfo    : redirected to composition child ZREFX_C_WF_ROW,
      _SiteVisit          : redirected to composition child ZREFX_C_ROW_SITEVISIT,
//      _Agencies           : redirected to composition child ZREFX_C_ROW_AGEN,
      _DigiSignRoot       : redirected to composition child ZREFX_C_ROW_DIGISIGN_ROOT,
      _City,
      _StatusText
}
