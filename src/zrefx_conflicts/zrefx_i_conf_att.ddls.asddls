@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Attachments Interface View'
define view entity ZREFX_I_CONF_ATT
  as select from zrefx_conf_att as Attachments
  association to parent ZREFX_I_CONFLICTS as _Conflicts on $projection.RequestId = _Conflicts.RequestId
{
  key request_id            as RequestId,
  key attachment_id         as AttachmentId,
      dmsid                 as Dmsid,
      documenttype          as Documenttype,
      documentname          as Documentname,
      category              as Category,
      filename              as Filename,
      @Semantics.mimeType: true
      mimetype              as Mimetype,
      mediatype             as Mediatype,
      content               as Content,
      notes                 as Notes,

//      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      lastchangedat         as Lastchangedat,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      locallastchangedat    as Locallastchangedat,

      /* Parent Association */
      _Conflicts
}
