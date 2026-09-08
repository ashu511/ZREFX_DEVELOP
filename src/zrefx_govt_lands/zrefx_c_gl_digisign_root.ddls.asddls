@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Root Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_GL_DIGISIGN_ROOT
  as projection on ZREFX_I_GL_DIGISIGN_ROOT
{
  key RequestId,
  key DigisignId,
      DigiSignReqId,
      Title,
      Statuscode,
      GovLand,
      CreatedBy,
      CreatedAt,

      _Agencies    : redirected to composition child ZREFX_C_GL_DIGISIGN_AGENCY,
      _Attachments : redirected to composition child ZREFX_C_GL_DIGITAL_ATTACHMENT,
      _GLRequest   : redirected to parent ZREFX_C_GL_REQUEST
}
