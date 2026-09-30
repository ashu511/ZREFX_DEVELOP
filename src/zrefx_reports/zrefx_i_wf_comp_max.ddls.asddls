@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Complaints WF Last record'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_WF_COMP_MAX     as select from zrefx_wf_com
//  as select from ZREFX_I_WF_COMPNS_RPT
{
  key complaint_id,
      max( stepcount ) as StepCount
}
group by
 complaint_id
