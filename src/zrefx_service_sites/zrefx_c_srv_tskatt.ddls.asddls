@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Task Attachments Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_SRV_TSKATT as projection on ZREFX_I_SRV_TSKATT
{
  key RequestId,
  key AttachmentId,
      RefId,
      Category,
      Dmsid,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ
}
