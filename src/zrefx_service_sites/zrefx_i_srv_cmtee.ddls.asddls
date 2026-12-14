@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Workflow Participants'
define view entity ZREFX_I_SRV_CMTEE as select from zrefx_srv_cmtee
  association to parent ZREFX_I_SRV_REQ as _SrvRequest on $projection.RequestId = _SrvRequest.RequestId
{
  key request_id        as RequestId,
  key participant_id    as ParticipantId,
      participant_role  as ParticipantRole,
      participant_name  as ParticipantName,
      email             as Email,
      mobile_number     as MobileNumber,
      internal_external as InternalExternal,
      badge_no          as BadgeNo,
      position_title    as PositionTitle,
      @Semantics.user.createdBy: true
      created_by        as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at        as CreatedAt,

      _SrvRequest
}
