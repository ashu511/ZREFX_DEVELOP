@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Root View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}

define root view entity ZREFX_I_LANDAUDIT
  as select from zrefx_land_audit

  composition [0..*] of ZREFX_I_LAND_ATT as _Attachments

{
  key land_audit_id      as LandAuditId,
      rebdprno           as Rebdprno,
      bukrs              as Bukrs,
      rebdbeno           as Rebdbeno,
      audit_date         as AuditDate,
      requester          as Requester,
      approver           as Approver,
      status             as Status,
      request_date       as RequestDate,
      approved_date      as ApprovedDate,
      lastchangedat      as LastChangedAt,
      locallastchangedat as LocalLAstChangedAt,
      _Attachments
}
