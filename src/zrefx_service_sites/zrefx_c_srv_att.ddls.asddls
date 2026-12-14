@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Attachments - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_SRV_ATT
  as projection on ZREFX_I_SRV_ATT
{
  key RequestId,
  key AttachmentId,
      DmsId,
      Category,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ
}
