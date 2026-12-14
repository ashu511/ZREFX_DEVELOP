@EndUserText.label: 'Maintain Judicial Rulings Configuration '
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZC_JudicialRulingsConf
  as projection on ZI_JudicialRulingsConf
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
  _JudicialRulingsCAll : redirected to parent ZC_JudicialRulingsConf_S,
  ConfigDeprecationCode_Critlty,
  _ConfignDeprecationCodeText.ConfignDeprecationCodeName as ConfigurationDeprecation_Text : localized
}
