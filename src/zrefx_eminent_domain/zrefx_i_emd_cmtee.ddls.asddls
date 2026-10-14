@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Participants - Base View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_CMTEE
  as select from zrefx_emd_cmtee as Committee
  association to parent ZREFX_I_EMD_REQ as _Request on $projection.RequestId = _Request.RequestId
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

      _Request
}
