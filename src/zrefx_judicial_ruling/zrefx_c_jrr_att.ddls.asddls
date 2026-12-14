@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Request Attachments Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_JRR_ATT
  as projection on ZREFX_I_JRR_ATT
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

      _JrrRequest : redirected to parent ZREFX_C_JRR_REQ
}
