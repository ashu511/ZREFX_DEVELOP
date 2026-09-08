@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Root'
define view entity ZREFX_I_GL_DIGISIGN_ROOT
  as select from zrefx_gl_digirt
  association to parent ZREFX_I_GL_REQUEST          as _GLRequest on $projection.RequestId = _GLRequest.RequestId
  composition of many ZREFX_I_GL_DIGISIGN_AGENCY    as _Agencies
  composition of many ZREFX_I_GL_DIGITAL_ATTACHMENT as _Attachments
{
  key request_id     as RequestId,
  key digisign_id    as DigisignId,
      digisign_reqid as DigiSignReqId,
      title          as Title,
      statuscode     as Statuscode,
      gov_land       as GovLand,
      created_by     as CreatedBy,
      created_at     as CreatedAt,

      _GLRequest,
      _Agencies,
      _Attachments
}
