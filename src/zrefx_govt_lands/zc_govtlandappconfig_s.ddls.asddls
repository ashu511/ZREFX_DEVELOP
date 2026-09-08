@EndUserText.label: 'Maintain GovtLand App Configuration Sing'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@UI: {
  headerInfo: {
    typeName: 'GovtlandAppConfi_S'
  }
}
@ObjectModel.semanticKey: [ 'SingletonID' ]
define root view entity ZC_GovtlandAppConfig_S
  provider contract TRANSACTIONAL_QUERY
  as projection on ZI_GovtlandAppConfig_S
{
  @UI.facet: [ {
    id: 'GovtlandAppConfig', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'GovtLand App Configuration', 
    position: 1 , 
    targetElement: '_GovtlandAppConfig'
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
  _GovtlandAppConfig : redirected to composition child ZC_GovtlandAppConfig
}
