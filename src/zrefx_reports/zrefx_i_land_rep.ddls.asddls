@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land View for Land Audit report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_LAND_REP 
  as select from zrefx_land
  association to parent ZREFX_I_LANDAUDIT_REP as _LandAudit on $projection.LandAuditId = _LandAudit.LandAuditId
{
  key land_audit_id      as LandAuditId,
  key land_id            as LandId,
      landno             as Landno,
      bukrs              as Bukrs,
      rebdbeno           as Rebdbeno,
      audit_date         as AuditDate,
      requester          as Requester,
      approver           as Approver,
      status             as Status,
      request_date       as RequestDate,
      approved_date      as ApprovedDate,
      lastchangedat      as Lastchangedat,
      locallastchangedat as Locallastchangedat,
      _LandAudit

}
