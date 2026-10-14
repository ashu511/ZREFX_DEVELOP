@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Task Attachments - Proj'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_TSKATT
  as projection on ZREFX_I_EMD_TSKATT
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

      /* Associations */
      _Request : redirected to parent ZREFX_C_EMD_REQ
}
