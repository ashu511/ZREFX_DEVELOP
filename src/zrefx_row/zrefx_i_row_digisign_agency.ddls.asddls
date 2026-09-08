@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Digital Signature Agencys'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_ROW_DIGISIGN_AGENCY
  as select from zrefx_row_digiag
  association     to parent ZREFX_I_ROW_DIGISIGN_ROOT as _DigiSignRoot on  $projection.RequestId  = _DigiSignRoot.RequestId
                                                                       and $projection.DigisignId = _DigiSignRoot.DigisignId
  association [1] to ZREFX_I_ROW_REQUEST              as _ROWRequest   on  $projection.RequestId = _ROWRequest.RequestId
{
  key request_id     as RequestId,
  key digisign_id    as DigisignId,
  key agency_id      as AgencyId,
      agency_name    as AgencyName,
      contact_mobile as ContactMobile,
      email          as Email,
      statuscode     as Statuscode,
      remarks        as Remarks,
      created_by     as CreatedBy,
      created_at     as CreatedAt,

      _DigiSignRoot,
      _ROWRequest
}
