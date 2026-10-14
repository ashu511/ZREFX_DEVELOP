@EndUserText.label: 'Maintain Eminent Domain Config Data'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZC_EminentDomainConfig
  as projection on ZI_EminentDomainConfig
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
  _EminentDomainConAll : redirected to parent ZC_EminentDomainConfig_S,
  ConfigDeprecationCode_Critlty,
  _ConfignDeprecationCodeText.ConfignDeprecationCodeName as ConfigurationDeprecation_Text : localized
}
