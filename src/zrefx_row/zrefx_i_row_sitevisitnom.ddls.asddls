@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Site Visit Nomination'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_ROW_SITEVISITNOM
  as select from zrefx_row_svn
  association to parent ZREFX_I_ROW_SITEVISIT as _SiteVisit on  $projection.Id        = _SiteVisit.Id
                                                            and $projection.RequestId = _SiteVisit.RequestId
   association [1..1] to ZREFX_I_ROW_REQUEST as _ROW on $projection.RequestId = _ROW.RequestId                                                           
{
  key id            as Id,
  key nomid             as NominationId,
  key request_id        as RequestId,
      nominatedby       as Nominatedby,
      nominatedat       as Nominatedat,
      entity            as Entity,
      firstname         as FirstName,
      lastname          as LastName,
      emailid           as Emailid,
      contactno         as Contactno,
      _SiteVisit,
      _ROW

}
