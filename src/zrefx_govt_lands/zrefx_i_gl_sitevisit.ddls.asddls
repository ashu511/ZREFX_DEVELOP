@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Site Visit'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_GL_SITEVISIT
  as select from zrefx_gl_sitevi
  association to parent ZREFX_I_GL_REQUEST     as _GLRequest on $projection.RequestId = _GLRequest.RequestId
  composition of many ZREFX_I_GL_SITEVISIT_ATT as _SiteAttachments
  composition of many ZREFX_I_GL_SITEVISITNOM  as _SiteVisitNom
{

  key siteid              as Id,
  key request_id          as RequestId,
      proposed_visit_date as ProposedVisitDate,
      reporting_time      as ReportingTime,
      remarks             as Remarks,
      agreed_date         as AgreedDate,
      gis_location_link   as GisLocationLink,
      outcome_mom         as OutcomeMom,
      outcome_photos      as OutcomePhotos,
      outcome_gis         as OutcomeGis,
      _SiteAttachments,
      _SiteVisitNom,
      _GLRequest

}
