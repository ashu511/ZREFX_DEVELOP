@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Attachments'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_ROW_DIGITAL_ATT
  as projection on ZREFX_I_ROW_DIGITAL_ATT
{
  key RequestId,
  key DigisignId,
  key DigitalAttachmentId,
      Dmsid,
      Digitalsignstatuscode,
      Digitalsignstatustext,
      Category,
      Filename,
      Mimetype,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,

      _DigiSignRoot : redirected to parent ZREFX_C_ROW_DIGISIGN_ROOT,
      _ROWRequest   : redirected to ZREFX_C_ROW_REQUEST
}
