@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for EMD Configs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_CONFIGS
  as select from zrefx_emd_config
{
  key object_id    as ObjectId,
  key environment  as Environment,
      config_value as ConfigValue,
      description  as Description
}
