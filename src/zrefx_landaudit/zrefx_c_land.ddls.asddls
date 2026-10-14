@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Attachment Consumption View'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_LAND
  as projection on ZREFX_I_LAND
{
  key    LandAuditId,
  key    LandId,
         Landno,
         Bukrs,
         Rebdbeno,
         AuditDate,
         Requester,
         Approver,
         Status,
         RequestDate,
         ApprovedDate,
         Lastchangedat,
         Locallastchangedat,
         _LandAudit : redirected to parent ZREFX_C_LANDAUDIT
}
