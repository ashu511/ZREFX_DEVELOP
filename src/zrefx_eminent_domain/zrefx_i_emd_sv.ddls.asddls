@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Site Visit - Base View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_SV
  as select from zrefx_emd_sv as SiteVisit
  association to parent ZREFX_I_EMD_REQ as _Request on $projection.RequestId = _Request.RequestId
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

      _Request
}
