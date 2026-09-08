@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Agencies Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_GL_DIGISIGN_AGENCY
  as projection on ZREFX_I_GL_DIGISIGN_AGENCY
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

      _DigiSignRoot : redirected to parent ZREFX_C_GL_DIGISIGN_ROOT,
      _GLRequest    : redirected to ZREFX_C_GL_REQUEST
}
