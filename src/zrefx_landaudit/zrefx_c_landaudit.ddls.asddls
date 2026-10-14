@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Consemption view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}

define root view entity ZREFX_C_LANDAUDIT
  provider contract transactional_query
  as projection on ZREFX_I_LANDAUDIT
{
  key LandAuditId,
      Rebdprno,
      Bukrs,
      Rebdbeno,
      AuditDate,
      Requester,
      Approver,
      Status,
      RequestDate,
      ApprovedDate,
      LastChangedAt,
      LocalLAstChangedAt,


      DivisionId,
      LandauditEmail,
      Landauditname_En,
      Landauditname_Ar,
      RequesterEmail,
      Requestername_En,
      Requestername_Ar,
      ReviewerEmail,
      Reviewername_Ar,
      Reviewername_En,
      Focal_Email,
      FocalName_ar,
      Focalname_En,

      _Land        : redirected to composition child ZREFX_C_LAND,
      _Attachments : redirected to composition child ZREFX_C_LAND_ATT,
      _Workflow    : redirected to composition child ZREFX_C_LAND_WF

}
