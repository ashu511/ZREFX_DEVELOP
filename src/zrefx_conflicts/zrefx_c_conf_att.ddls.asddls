@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Attachments Projection View'
@Metadata.allowExtensions: true
define view entity ZREFX_C_CONF_ATT
  as projection on ZREFX_I_CONF_ATT
{
  key RequestId,
  key AttachmentId,
      Dmsid,
      Documenttype,
      Documentname,
      Category,
      Filename,
      Mimetype,
      Mediatype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,
      Lastchangedat,
      Locallastchangedat,

      /* Redirected Parent Association */
      _Conflicts : redirected to parent ZREFX_C_CONFLICTS
}
