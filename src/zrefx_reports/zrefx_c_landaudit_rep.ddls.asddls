@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land View for Land Audit report Consumption view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZREFX_C_LANDAUDIT_REP
 provider contract transactional_query
  as projection on ZREFX_I_LANDAUDIT_REP
{
  @EndUserText.label: 'Land Audit Id'
  key LandAuditId,
  
//      Rebdprno,
//      Bukrs,
//      Rebdbeno,
//      AuditDate,
      Requester,
      Approver,
      StatusText as Status,
      RequestDate,
      ApprovedDate,
//      LastChangedAt,
//      LocalLAstChangedAt,
//
//
//      DivisionId,
      LandauditEmail,
      Landauditname_En,
      Landauditname_Ar,
//      RequesterEmail,
//      Requestername_En,
//      Requestername_Ar,
//      ReviewerEmail,
//      Reviewername_Ar,
//      Reviewername_En,
//      Focal_Email,
//      FocalName_ar,
//      Focalname_En,

      _Land        : redirected to composition child ZREFX_C_LAND_REP,
      _Attachments : redirected to composition child ZREFX_C_LAND_ATT_REP
//      _Workflow    : redirected to composition child ZREFX_C_LAND_WF

}
