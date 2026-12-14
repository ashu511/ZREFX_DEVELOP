@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Reminders Interface'
define view entity ZREFX_I_JRR_REM
  as select from zrefx_jrr_rem
  association to parent ZREFX_I_JRR_REQ as _JrrRequest on $projection.RequestId = _JrrRequest.RequestId
{
  key request_id          as RequestId,
  key channel             as Channel,
      mobile_number       as MobileNumber,
      email               as Email,
      initial_sent        as InitialSent,
      first_reminder_sent as FirstReminderSent,
      final_reminder_sent as FinalReminderSent,
      @Semantics.user.createdBy: true
      created_by          as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at          as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by     as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at     as LastChangedAt,

      _JrrRequest
}
