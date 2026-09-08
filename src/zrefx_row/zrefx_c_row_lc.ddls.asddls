@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Classification for ROW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_ROW_LC
  as projection on ZREFX_I_ROW_LC
{
  key RequestId,
  key DigisignId,
  key LandClassificationId,
      Title,
      StatusCode,
      SeLand,
      GovLand,
      PrivateLand,
      CreatedBy,
      CreatedAt,

      /* Associations */
     _ROWRequest           : redirected to ZREFX_C_ROW_REQUEST,
      _DigisignRoot         : redirected to parent ZREFX_C_ROW_DIGISIGN_ROOT,
      _LandClassAttachments : redirected to composition child ZREFX_C_ROW_LC_ATT
}
