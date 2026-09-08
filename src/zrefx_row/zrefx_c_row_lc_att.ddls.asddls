@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Classification Attachment for ROW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_ROW_LC_ATT
  as projection on ZREFX_I_ROW_LC_ATT
{
  key RequestId,
  key DigisignId,
  key LandClassificationId, 
  key LcAttachmentId,
      DmsId,
      Category,
      FileName,
      MimeType,
      Content,
      Notes,
      CreatedBy,
      CreatedAt,
      /* Associations */
      _ROWRequest         : redirected to ZREFX_C_ROW_REQUEST,
      _DigisignRoot       : redirected to ZREFX_C_ROW_DIGISIGN_ROOT,
      _LandClassification : redirected to parent ZREFX_C_ROW_LC
}
