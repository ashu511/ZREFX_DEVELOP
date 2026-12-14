@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judical Counter Case Number'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_JUDICAL_CCNO_VH   as select distinct from zrefx_jrr_req
{
      @EndUserText.label:'Counter Case Number'
  key court_case_number
} where court_case_number != ''
