@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Attachments'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_ROW_DIGITAL_ATT
  as select from zrefx_row_digi_a
  association     to parent ZREFX_I_ROW_DIGISIGN_ROOT as _DigiSignRoot on  $projection.RequestId  = _DigiSignRoot.RequestId
                                                                       and $projection.DigisignId = _DigiSignRoot.DigisignId
  association [1] to ZREFX_I_ROW_REQUEST              as _ROWRequest   on  $projection.RequestId = _ROWRequest.RequestId
{
  key request_id            as RequestId,
  key digisign_id           as DigisignId,
  key digital_attachment_id as DigitalAttachmentId,
      dmsid                 as Dmsid,
      digitalsignstatuscode as Digitalsignstatuscode,
      digitalsignstatustext as Digitalsignstatustext,
      category              as Category,
      filename              as Filename,
      mimetype              as Mimetype,
      content               as Content,
      notes                 as Notes,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      _DigiSignRoot,
      _ROWRequest

}
