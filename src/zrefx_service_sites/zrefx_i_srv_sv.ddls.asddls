@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Site Visit Interface'
define view entity ZREFX_I_SRV_SV as select from zrefx_srv_sv
  association to parent ZREFX_I_SRV_REQ as _SrvRequest on $projection.RequestId = _SrvRequest.RequestId
{
  key request_id     as RequestId,
  key site_id        as SiteId,
      land_id        as LandId,
      visit_type     as VisitType,
      visit_date     as VisitDate,
      reporting_time as ReportingTime,
      meeting_point  as MeetingPoint,
      @Semantics.user.createdBy: true
      created_by     as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at     as CreatedAt,

      _SrvRequest
}
