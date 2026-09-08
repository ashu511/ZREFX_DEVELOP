@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Classification'
define view entity ZREFX_I_ROW_LC
  as select from zrefx_row_landc
  association     to parent ZREFX_I_ROW_DIGISIGN_ROOT as _DigisignRoot on  $projection.RequestId  = _DigisignRoot.RequestId
                                                                       and $projection.DigisignId = _DigisignRoot.DigisignId
  association [1] to ZREFX_I_ROW_REQUEST              as _ROWRequest   on  $projection.RequestId = _ROWRequest.RequestId
  composition of many ZREFX_I_ROW_LC_ATT              as _LandClassAttachments
{
  key request_id            as RequestId,
  key digisign_id           as DigisignId,
  key landclassification_id as LandClassificationId,
      title                 as Title,
      statuscode            as StatusCode,
      se_land               as SeLand,
      gov_land              as GovLand,
      private_land          as PrivateLand,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      _ROWRequest,
      _DigisignRoot,
      _LandClassAttachments
}
