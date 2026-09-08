@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Root Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_ROW_DIGISIGN_ROOT
  as projection on ZREFX_I_ROW_DIGISIGN_ROOT
{
  key RequestId,
  key DigisignId,
      DigiSignReqId,
      Title,
      Statuscode,

      CreatedBy,
      CreatedAt,

      _Agencies    : redirected to composition child ZREFX_C_ROW_DIGISIGN_AGENCY,
      _Attachments : redirected to composition child ZREFX_C_ROW_DIGITAL_ATT,
      _ROWRequest   : redirected to parent ZREFX_C_ROW_REQUEST,
       _LandClassifications : redirected to composition child ZREFX_C_ROW_LC
      
}
