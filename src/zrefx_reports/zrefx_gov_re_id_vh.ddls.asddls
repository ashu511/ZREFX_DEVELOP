@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Realestate Reviewer ID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GOV_RE_ID_VH
  as select from zrefx_gl
{
  key   request_id       as RequestId,
  key   re_reviewer      as RERviewer,
        re_reviewer_name as RERviewerName
}
