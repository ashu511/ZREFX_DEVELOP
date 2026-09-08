@EndUserText.label: 'Maintain GovtLand App Configuration'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZC_GovtlandAppConfig
  as projection on ZI_GovtlandAppConfig
{
  key ObjectId,
  key Environment,
  ConfigValue,
  Description,
  @ObjectModel.text.element: [ 'ConfigurationDeprecation_Text' ]
  ConfigDeprecationCode,
  ChangedAt,
  @Consumption.hidden: true
  LocChangedAt,
  @Consumption.hidden: true
  SingletonID,
  _GovtlandAppConfi_S : redirected to parent ZC_GovtlandAppConfig_S,
  ConfigDeprecationCode_Critlty,
  _ConfignDeprecationCodeText.ConfignDeprecationCodeName as ConfigurationDeprecation_Text : localized
}
