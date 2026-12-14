@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land View for Land Audit report Consumption'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZREFX_C_LAND_REP 

as projection on ZREFX_I_LAND_REP
{
  key    LandAuditId,
  key    LandId,
         Landno,
         Bukrs,
         Rebdbeno,
//         AuditDate,
//         Requester,
//         Approver,
//         Status,
//         RequestDate,
//         ApprovedDate,
//         Lastchangedat,
//         Locallastchangedat,
         _LandAudit : redirected to parent ZREFX_C_LANDAUDIT_REP
}
