@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Reminders Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_JRR_REM
  as projection on ZREFX_I_JRR_REM
{
  key RequestId,
  key Channel,
      MobileNumber,
      Email,
      InitialSent,
      FirstReminderSent,
      FinalReminderSent,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,

      _JrrRequest : redirected to parent ZREFX_C_JRR_REQ
}
