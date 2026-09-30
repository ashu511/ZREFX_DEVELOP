@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Request for GL'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.semanticKey: ['RequestId']
define root view entity ZREFX_I_GL_REQUEST
  as select from zrefx_gl
  association [1] to ZREFX_DOV_CITY                 as _City       on $projection.City = _City.Value
  association [1] to ZREFX_DOV_STATUS               as _StatusText on $projection.Statuscode = _StatusText.Value
  composition of many ZREFX_I_GL_REQUEST_ATTACHMENT as _RequestAttachments
  composition of many ZREFX_I_GL_WORKFLOW_INSTANCE  as _WorkflowInstance
  composition of many ZREFX_I_GL_SITEVISIT          as _SiteVisit
  composition of many ZREFX_I_GL_DIGISIGN_ROOT      as _DigiSignRoot
{
  key request_id              as RequestId,
      requestdate             as Requestdate,
      requesttype             as Requesttype,
      requestdescription      as Requestdescription,
      requestpurpose          as Requestpurpose,
      businessjustification   as Businessjustification,
      @ObjectModel.text.association: '_StatusText'
      statuscode              as Statuscode,
      projectname             as Projectname,
      projectname_ar          as ProjectnameA,
      wbsprojectno            as Wbsprojectno,
      stagegateprojectno      as Stagegateprojectno,
      projectbudgetyear       as Projectbudgetyear,
      projectapprovalyear     as Projectapprovalyear,
      projectcostsar          as Projectcostsar,
      projectstartdate        as Projectstartdate,
      projectenddate          as Projectenddate,
      hijristartdate          as Hijristartdate,
      hijrienddate            as Hijrienddate,
      plancompletiondate      as Plancompletiondate,
      actualcompletiondate    as Actualcompletiondate,
      stationtype             as Stationtype,
      voltagekv               as Voltagekv,
      capacitymva             as Capacitymva,
      cablelengthkm           as Cablelengthkm,
      facilitytype            as Facilitytype,
      landcategory            as Landcategory,
      widthmrequested         as Widthmrequested,
      lengthmrequested        as Lengthmrequested,
      areasqmrequested        as Areasqmrequested,
      gislocationlink         as Gislocationlink,
      gisprojectid            as Gisprojectid,
      previousrequestno       as Previousrequestno,
      previousrequestor_dept  as PreviousRequestorDept,
      previousrequestor_id    as PreviousRequestorId,
      previousrequestor_name  as PreviousRequestorName,
      additionalcomments      as Additionalcomments,
      userid                  as Userid,
      username                as Username,
      initiatorid             as Initiatorid,
      initiatororganization   as Initiatororganization,
      initiator_org_txt       as InitiatorOrgText,
      initiator_org_txt_ar    as InitiatorOrgTextA,
      initiatorfullname       as Initiatorfullname,
      initiatorfullname_ar    as InitiatorfullnameA,
      employeenumber          as Employeenumber,
      emailaddress            as Emailaddress,
      contactnumber           as Contactnumber,
      @ObjectModel.text.association: '_City'
      city                    as City,
      othercity               as Othercity,
      region                  as Region,
      govtauthority           as GovtAuthority,
      requireddate            as RequiredDate,
      confirminformation      as ConfirmInformation,
      consentdate             as ConsentDate,
      req_org                 as RequestorOrg,
      req_org_text            as RequestorOrgText,
      req_org_text_ar         as RequestorOrgAText,
      re_division_org         as REDivOrg,
      re_division_text        as REDivOrgText,
      re_division_text_ar     as REDivOrgAText,
      re_reviewer             as REReviewer,
      re_reviewer_email       as RERevEmail,
      req_focal_point         as REQFocalPoint,
      req_focal_point_email   as REQFocalPointEmail,
      re_reviewer_name        as REReviewerName,
      req_focal_point_name    as REQFocalPointName,
      req_focal_point_contact as REQFocalPointContact,
      req_focal_accepted      as REQFocalAccepted,

      _RequestAttachments,
      _WorkflowInstance,
      _SiteVisit,
      _DigiSignRoot,
      _City,
      _StatusText
}
