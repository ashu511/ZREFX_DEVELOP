@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Task Attachments Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_JRR_TSKATT
  as projection on ZREFX_I_JRR_TSKATT
{
  key RequestId,
  key AttachmentId,
      RefId,
      Category,
      DmsId,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      _JrrRequest : redirected to parent ZREFX_C_JRR_REQ
}
