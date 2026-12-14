@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Tree View1 - Header data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_H_LAND_AUDIT_REPORT
  as select from ZREFX_I_LANDAUDIT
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
      Focalname_En

}
