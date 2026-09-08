@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for GLRequest Attachment'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_GL_REQUEST_ATTACHMENT
  as projection on ZREFX_I_GL_REQUEST_ATTACHMENT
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
      _GLRequest : redirected to parent ZREFX_C_GL_REQUEST
}
