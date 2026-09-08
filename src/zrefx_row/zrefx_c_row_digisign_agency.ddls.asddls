@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Agencys'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_ROW_DIGISIGN_AGENCY
  as projection on ZREFX_I_ROW_DIGISIGN_AGENCY
{
  key RequestId,
  key DigisignId,
  key AgencyId,
      AgencyName,
      ContactMobile,
      Email,
      Statuscode,
      Remarks,
      CreatedBy,
      CreatedAt,
      _DigiSignRoot : redirected to parent ZREFX_C_ROW_DIGISIGN_ROOT,
      _ROWRequest   : redirected to ZREFX_C_ROW_REQUEST

}
