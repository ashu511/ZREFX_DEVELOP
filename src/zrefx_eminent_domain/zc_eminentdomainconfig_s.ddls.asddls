@EndUserText.label: 'Maintain Eminent Domain Config Data Sing'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@UI: {
  headerInfo: {
    typeName: 'EminentDomainConAll'
  }
}
@ObjectModel.semanticKey: [ 'SingletonID' ]
define root view entity ZC_EminentDomainConfig_S
  provider contract TRANSACTIONAL_QUERY
  as projection on ZI_EminentDomainConfig_S
{
  @UI.facet: [ {
    id: 'EminentDomainConfig', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Eminent Domain Config Data', 
    position: 1 , 
    targetElement: '_EminentDomainConfig'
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
  _EminentDomainConfig : redirected to composition child ZC_EminentDomainConfig
}
