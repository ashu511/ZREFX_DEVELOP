@EndUserText.label: 'Maintain Judicial Rulings Configuration '
@AccessControl.authorizationCheck: #NOT_REQUIRED
@UI: {
  headerInfo: {
    typeName: 'JudicialRulingsCAll'
  }
}
@ObjectModel.semanticKey: [ 'SingletonID' ]
define root view entity ZC_JudicialRulingsConf_S
  provider contract TRANSACTIONAL_QUERY
  as projection on ZI_JudicialRulingsConf_S
{
  @UI.facet: [ {
    id: 'JudicialRulingsConf', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Judicial Rulings Configuration Table', 
    position: 1 , 
    targetElement: '_JudicialRulingsConf'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key SingletonID,
  @UI.hidden: true
  LastChangedAtMax,
  @ObjectModel.text.element: [ 'TransportRequestDescription' ]
  @UI.identification: [ {
    position: 1 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  TransportRequestID,
  @UI.hidden: true
  _ABAPTransportRequestText.TransportRequestDescription : localized,
  _JudicialRulingsConf : redirected to composition child ZC_JudicialRulingsConf
}
