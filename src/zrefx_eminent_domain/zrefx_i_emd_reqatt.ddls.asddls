@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Attachments'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_REQATT
  as select from zrefx_emd_reqatt
  association to parent ZREFX_I_EMD_REQ as _EmdRequest on $projection.RequestId = _EmdRequest.RequestId
{
  key request_id    as RequestId,
  key attachment_id as AttachmentId,
      dmsid         as Dmsid,
      category      as Category,
      filename      as Filename,
      mimetype      as Mimetype,
      content       as Content,
      notes         as Notes,
      @Semantics.user.createdBy: true
      created_by    as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at    as CreatedAt,
      
      _EmdRequest
}
