@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for SRV Configs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_SRV_CONFIGS
  as select from ZREFX_I_SRV_CONFIGS
{
  key ObjectId,
  key Environment,
      ConfigValue,
      Description
}
