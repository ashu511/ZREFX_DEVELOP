@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Task Attachments - Base'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_TSKATT
  as select from zrefx_emd_tskatt as TaskAttachment
  association to parent ZREFX_I_EMD_REQ as _Request on $projection.RequestId = _Request.RequestId
{
  key request_id    as RequestId,
  key attachment_id as AttachmentId,
      ref_id        as RefId,
      category      as Category,
      dmsid         as DmsId,
      filename      as Filename,
      mimetype      as Mimetype,
      content       as Content,
      notes         as Notes,
      @Semantics.user.createdBy: true
      created_by    as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at    as CreatedAt,

      _Request
}
