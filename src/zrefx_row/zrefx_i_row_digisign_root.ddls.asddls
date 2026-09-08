@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Root'
define view entity ZREFX_I_ROW_DIGISIGN_ROOT
  as select from zrefx_row_digirt
  association to parent ZREFX_I_ROW_REQUEST          as _ROWRequest on $projection.RequestId = _ROWRequest.RequestId
  composition of many ZREFX_I_ROW_DIGISIGN_AGENCY    as _Agencies
  composition of many ZREFX_I_ROW_DIGITAL_ATT as _Attachments
  composition of many ZREFX_I_ROW_LC   as _LandClassifications
{
  key request_id     as RequestId,
  key digisign_id    as DigisignId,
      digisign_reqid as DigiSignReqId,
      title          as Title,
      statuscode     as Statuscode,

      created_by     as CreatedBy,
      created_at     as CreatedAt,

      _ROWRequest,
      _Agencies,
      _Attachments,
      _LandClassifications
}
