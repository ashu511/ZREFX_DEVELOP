@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Classification Attachments'
define view entity ZREFX_I_ROW_LC_ATT
  as select from zrefx_row_lc_att
  association     to parent ZREFX_I_ROW_LC     as _LandClassification on  $projection.RequestId      = _LandClassification.RequestId
                                                                      and $projection.DigisignId     = _LandClassification.DigisignId
                                                                      and $projection.LandClassificationId = _LandClassification.LandClassificationId
                                                                      
                                                                      
  association [1] to ZREFX_I_ROW_REQUEST       as _ROWRequest         on  $projection.RequestId = _ROWRequest.RequestId
  association [1] to ZREFX_I_ROW_DIGISIGN_ROOT as _DigisignRoot       on  $projection.RequestId  = _DigisignRoot.RequestId
                                                                      and $projection.DigisignId = _DigisignRoot.DigisignId
{
  key request_id       as RequestId,
  key digisign_id      as DigisignId,
  key landclassification_id as LandClassificationId, 
  key lc_attachment_id as LcAttachmentId,
      dmsid            as DmsId,
      category         as Category,
      filename         as FileName,
      mimetype         as MimeType,
      content          as Content,
      notes            as Notes,
      created_by       as CreatedBy,
      created_at       as CreatedAt,

      _DigisignRoot,
      _ROWRequest,
      _LandClassification
}
