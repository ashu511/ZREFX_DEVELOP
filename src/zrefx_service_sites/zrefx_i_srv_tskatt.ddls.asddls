@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Task Attachments Interface'
define view entity ZREFX_I_SRV_TSKATT as select from zrefx_srv_tskatt
  association to parent ZREFX_I_SRV_REQ as _SrvRequest on $projection.RequestId = _SrvRequest.RequestId
{
  key request_id    as RequestId,
  key attachment_id as AttachmentId,
      ref_id        as RefId,
      category      as Category,
      dmsid         as Dmsid,
      filename      as Filename,
      mimetype      as Mimetype,
      content       as Content,
      notes         as Notes,
      @Semantics.user.createdBy: true
      created_by    as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at    as CreatedAt,

      _SrvRequest
}
