@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Attachment Consumption View'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_LAND_ATT
  as projection on ZREFX_I_LAND_ATT
{
  key LandAuditId,
  key AttachmentId,

      Dmsid,
      Documenttype,
      Documentname,
      Category,
      Filename,
      Mediatype,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,

      _LandAudit : redirected to parent ZREFX_C_LANDAUDIT
}
