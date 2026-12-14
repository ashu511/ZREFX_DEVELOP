@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Site Visit Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_SRV_SV as projection on ZREFX_I_SRV_SV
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
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ
}
