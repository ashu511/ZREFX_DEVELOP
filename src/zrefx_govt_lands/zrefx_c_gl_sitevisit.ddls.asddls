@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view - Site Visit'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_GL_SITEVISIT
  as projection on ZREFX_I_GL_SITEVISIT
{
  key   Id,
  key   RequestId,
        ProposedVisitDate,
        ReportingTime,
        Remarks,
        AgreedDate,
        GisLocationLink,
        OutcomeMom,
        OutcomePhotos,
        OutcomeGis,
        _SiteAttachments : redirected to composition child ZREFX_C_GL_SITEVISIT_ATT,
        _SiteVisitNom    : redirected to composition child ZREFX_C_GL_SITEVISITNOM,
        _GLRequest       : redirected to parent ZREFX_C_GL_REQUEST

}
