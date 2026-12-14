@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Workflow Participants'
@Metadata.allowExtensions: true
define view entity ZREFX_C_SRV_CMTEE as projection on ZREFX_I_SRV_CMTEE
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
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ
}
