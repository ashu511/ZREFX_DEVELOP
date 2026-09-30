@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Workflow Max Step'
define view entity ZREFX_I_WF_COMPNS_MAX
    as select from ZREFX_I_WF_COMPNS
//  as select from ZREFX_I_WF_COMPNS_RPT
{
  key CompensationId,
      max( StepCount ) as StepCount
}
group by
  CompensationId;
