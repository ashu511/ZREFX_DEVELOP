@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for Site Nominations'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_GL_SITEVISITNOM
  as projection on ZREFX_I_GL_SITEVISITNOM
{
  key Id,
  key NominationId,
  key RequestId,
      Nominatedby,
      Nominatedat,
      Entity,
      FirstName,
      LastName,
      Emailid,
      Contactno,
      /* Associations */
      _GLRequest : redirected to ZREFX_C_GL_REQUEST,
      _SiteVisit : redirected to parent ZREFX_C_GL_SITEVISIT
}
