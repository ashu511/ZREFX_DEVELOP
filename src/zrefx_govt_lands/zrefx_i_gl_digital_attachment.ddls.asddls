@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DigitalSign attachment for GL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_GL_DIGITAL_ATTACHMENT
  as select from zrefx_gl_digi_a
  association     to parent ZREFX_I_GL_DIGISIGN_ROOT as _DigiSignRoot on  $projection.RequestId  = _DigiSignRoot.RequestId
                                                                      and $projection.DigisignId = _DigiSignRoot.DigisignId
  association [1] to ZREFX_I_GL_REQUEST              as _GLRequest    on  $projection.RequestId = _GLRequest.RequestId
{
  key request_id            as RequestId,
  key digisign_id           as DigisignId,
  key digital_attachment_id as DigitalAttachmentId,
      dmsid                 as Dmsid,
      digitalsignstatuscode as Digisignattstatuscode,
      digitalsignstatustext as Digisignattstatustext,
      category              as Category,
      filename              as Filename,
      mimetype              as Mimetype,
      content               as Content,
      notes                 as Notes,
      created_by            as CreatedBy,
      created_at            as CreatedAt,

      _DigiSignRoot,
      _GLRequest
}
