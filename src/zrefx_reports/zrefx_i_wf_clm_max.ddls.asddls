
@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claim WF Last record'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_WF_CLM_MAX      as select from zrefx_wf_clm
//  as select from ZREFX_I_WF_COMPNS_RPT
{
  key claim_id,
      max( stepcount ) as StepCount
}
group by
 claim_id
