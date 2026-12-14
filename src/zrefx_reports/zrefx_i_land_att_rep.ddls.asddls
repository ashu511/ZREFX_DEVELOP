@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit attachment'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_LAND_ATT_REP   as select from zrefx_land_att

  association to parent ZREFX_I_LANDAUDIT_REP as _LandAudit on $projection.LandAuditId = _LandAudit.LandAuditId

{
  key land_audit_id as LandAuditId,
  key attachment_id as AttachmentId,
      dmsid         as Dmsid,
      documenttype  as Documenttype,
      documentname  as Documentname,
      category      as Category,
      filename      as Filename,
      mediatype     as Mediatype,
      mimetype      as Mimetype,
      content       as Content,
      notes         as Notes,
      created_by    as CreatedBy,
      created_at    as CreatedAt,
      lastchangedat as LastChangedAt,
      locallastchangedat as LocalLastChangedAt,
      _LandAudit
}
