@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Realestate Reviewer Value'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_ROW_RE_ID_VH
  as select from zrefx_row as _Row
{
  key request_id       as RequestId,
  key re_reviewer      as REReviewer,
      re_reviewer_name as REReviewerName
}
