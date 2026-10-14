@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Site Visit - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_SV
  as projection on ZREFX_I_EMD_SV
{
  key RequestId,
  key SiteId,
      LandId,
      VisitType,
      VisitDate,
      ReportingTime,
      MeetingPoint,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _Request : redirected to parent ZREFX_C_EMD_REQ
}
