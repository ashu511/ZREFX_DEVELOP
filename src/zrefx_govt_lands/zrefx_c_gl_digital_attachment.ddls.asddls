@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DigitalSign attachment for GL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_GL_DIGITAL_ATTACHMENT
  as projection on ZREFX_I_GL_DIGITAL_ATTACHMENT
{
  key RequestId,
  key DigisignId,
  key DigitalAttachmentId,
      Dmsid,
      Digisignattstatuscode,
      Digisignattstatustext,
      Category,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _DigiSignRoot : redirected to parent ZREFX_C_GL_DIGISIGN_ROOT,
      _GLRequest    : redirected to ZREFX_C_GL_REQUEST
}
