@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for EMD Configs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_CONFIGS
  as select from ZREFX_I_EMD_CONFIGS
{
  key ObjectId,
  key Environment,
      ConfigValue,
      Description
}
