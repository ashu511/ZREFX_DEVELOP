@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent RE_DIC_ORG VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_RE_DIV_ORG_VH
  as select distinct from zrefx_emd_req
{
      //      @EndUserText.label: 'Request ID'
      //  key request_id,
      @EndUserText.label: 'RE Div Org'
  key re_division_org,
  @EndUserText.label: 'RE Div Org Text'
      re_division_text
} where re_division_org != ''
