@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for SRV Configs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_SRV_CONFIGS
  as select from zrefx_srv_config
{
  key object_id    as ObjectId,
  key environment  as Environment,
      config_value as ConfigValue,
      description  as Description
}
