@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Request for ROW'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
//@ObjectModel.semanticKey: ['RequestId']
define  view entity ZREFX_I_ROW_SITEVISIT
  as select from zrefx_row_sitevi
  association to parent ZREFX_I_ROW_REQUEST as _Row on $projection.RequestId = _Row.RequestId
  composition of many ZREFX_I_ROW_SITEVISIT_ATT as _SiteAttachments
  composition of many ZREFX_I_ROW_SITEVISITNOM  as _SiteVisitNom
{

  key id              as Id,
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

    _Row

}
