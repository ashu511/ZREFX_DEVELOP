@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for Land Request'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.semanticKey: ['RequestId']
define root view entity ZREFX_C_GL_REQUEST
  provider contract transactional_query
  as projection on ZREFX_I_GL_REQUEST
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

      @EndUserText.label: 'Initiator ID'
      Initiatorid,

      @EndUserText.label: 'Initiator Full Name'
      Initiatorfullname,

      @EndUserText.label: 'Initiator Full Name (Arabic)'
      InitiatorfullnameA,

      @EndUserText.label: 'Initiator Organization'
      Initiatororganization,

      @EndUserText.label: 'Initiator Organization Text'
      InitiatorOrgText,

      @EndUserText.label: 'Initiator Organization Arabic Text'
      InitiatorOrgTextA,

      @EndUserText.label: 'Employee Number'
      Employeenumber,

      @EndUserText.label: 'Email Address'
      Emailaddress,

      @EndUserText.label: 'Contact Number'
      Contactnumber,

      @EndUserText.label: 'Business Justification'
      Businessjustification,

      @EndUserText.label: 'Status Code'
      Statuscode,

      @EndUserText.label: 'Previous Request Number'
      Previousrequestno,

      @EndUserText.label: 'Previous Requestor Department'
      PreviousRequestorDept,

      @EndUserText.label: 'Previous Requesor ID'
      PreviousRequestorId,

      @EndUserText.label: 'Previous Requestor Name'
      PreviousRequestorName,

      @EndUserText.label: 'Project Name (English)'
      Projectname,

      @EndUserText.label: 'Project Name (Arabic)'
      ProjectnameA,

      @EndUserText.label: 'WBS Project Number'
      Wbsprojectno,

      @EndUserText.label: 'Stage Gate Project Number'
      Stagegateprojectno,

      @EndUserText.label: 'Project Budget Year'
      Projectbudgetyear,

      @EndUserText.label: 'Project Approval Year'
      Projectapprovalyear,

      @EndUserText.label: 'Project Cost (SAR)'
      Projectcostsar,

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

      @EndUserText.label: 'Additional Comments'
      Additionalcomments,

      @EndUserText.label: 'User ID'
      Userid,

      @EndUserText.label: 'User Name'
      Username,

      @EndUserText.label: 'City'
      City,

      @EndUserText.label: 'Other City'
      Othercity,

      @EndUserText.label: 'Region'
      Region,

      @EndUserText.label: 'City Description'
      _City.City              as CityDescription,

      @EndUserText.label: 'Status Text'
      _StatusText.Description as StatusDescription,

      @EndUserText.label: 'Confirm Information'
      ConfirmInformation,

      @EndUserText.label: 'Consent Date'
      ConsentDate,

      @EndUserText.label: 'Government Authority'
      GovtAuthority,

      @EndUserText.label: 'Required Date'
      RequiredDate,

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

      @EndUserText.label: 'Requester Focal'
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

      _RequestAttachments : redirected to composition child ZREFX_C_GL_REQUEST_ATTACHMENT,
      _WorkflowInstance   : redirected to composition child ZREFX_C_GL_WORKFLOW_INSTANCE,
      _SiteVisit          : redirected to composition child ZREFX_C_GL_SITEVISIT,
      _DigiSignRoot       : redirected to composition child ZREFX_C_GL_DIGISIGN_ROOT,
      _City,
      _StatusText
}
