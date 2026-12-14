@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings Configs'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_JRR_CONFIGS
  as select from zrefx_jrr_cfg
{
  key object_id    as ObjectId,
  key environment  as Environment,
      config_value as ConfigValue,
      description  as Description
}
where
      configdeprecationcode is initial
