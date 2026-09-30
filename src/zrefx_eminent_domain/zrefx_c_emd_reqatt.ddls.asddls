@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Attachments - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_REQATT
  as projection on ZREFX_I_EMD_REQATT
{
  key RequestId,
  key AttachmentId,
      Dmsid,
      Category,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _EmdRequest : redirected to parent ZREFX_C_EMD_REQ
}
