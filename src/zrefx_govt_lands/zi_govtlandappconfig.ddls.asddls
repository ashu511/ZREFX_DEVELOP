@EndUserText.label: 'GovtLand App Configuration'
@AccessControl.authorizationCheck: #MANDATORY
define view entity ZI_GovtlandAppConfig
  as select from ZREFX_GL_CONFIG
  association to parent ZI_GovtlandAppConfig_S as _GovtlandAppConfi_S on $projection.SingletonID = _GovtlandAppConfi_S.SingletonID
  association [0..*] to I_ConfignDeprecationCodeText as _ConfignDeprecationCodeText on $projection.ConfigDeprecationCode = _ConfignDeprecationCodeText.ConfigurationDeprecationCode
{
  key OBJECT_ID as ObjectId,
  key ENVIRONMENT as Environment,
  CONFIG_VALUE as ConfigValue,
  DESCRIPTION as Description,
  @Consumption.valueHelpDefinition: [ {
    entity: {
      name: 'I_ConfignDeprecationCode', 
      element: 'ConfigurationDeprecationCode'
    }, 
    useForValidation: true
  } ]
  CONFIGDEPRECATIONCODE as ConfigDeprecationCode,
  @Semantics.systemDateTime.lastChangedAt: true
  CHANGED_AT as ChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  LOC_CHANGED_AT as LocChangedAt,
  1 as SingletonID,
  _GovtlandAppConfi_S,
  case when CONFIGDEPRECATIONCODE = 'W' then 2 when CONFIGDEPRECATIONCODE = 'E' then 1 else 3 end as ConfigDeprecationCode_Critlty,
  _ConfignDeprecationCodeText
}
