@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Participants - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_CMTEE
  as projection on ZREFX_I_EMD_CMTEE
{
  key RequestId,
  key ParticipantId,
      ParticipantRole,
      ParticipantName,
      Email,
      MobileNumber,
      InternalExternal,
      BadgeNo,
      PositionTitle,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _Request : redirected to parent ZREFX_C_EMD_REQ
}
