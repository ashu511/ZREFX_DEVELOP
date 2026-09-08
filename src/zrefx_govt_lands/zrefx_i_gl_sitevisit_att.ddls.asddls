@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Site Visit Attachment for GL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_GL_SITEVISIT_ATT
  as select from zrefx_gl_visita
  association        to parent ZREFX_I_GL_SITEVISIT as _SiteVisit on  $projection.SiteId    = _SiteVisit.Id
                                                                  and $projection.RequestId = _SiteVisit.RequestId
  association [1..1] to ZREFX_I_GL_REQUEST          as _GLRequest on  $projection.RequestId = _GLRequest.RequestId

{

  key request_id    as RequestId,
  key siteid        as SiteId,
  key attachment_id as SiteVisitAttachmentId,
      dmsid         as Dmsid,
      category      as Category,
      filename      as Filename,
      mimetype      as Mimetype,
      content       as Content,
      notes         as Notes,
      created_by    as CreatedBy,
      created_at    as CreatedAt,

      _SiteVisit,
      _GLRequest

}
