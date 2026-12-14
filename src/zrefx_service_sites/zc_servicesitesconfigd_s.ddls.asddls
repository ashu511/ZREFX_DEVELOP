@EndUserText.label: 'Maintain Service Sites Config Data Singl'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@UI: {
  headerInfo: {
    typeName: 'ServiceSitesConfAll'
  }
}
@ObjectModel.semanticKey: [ 'SingletonID' ]
define root view entity ZC_ServiceSitesConfigD_S
  provider contract TRANSACTIONAL_QUERY
  as projection on ZI_ServiceSitesConfigD_S
{
  @UI.facet: [ {
    id: 'ServiceSitesConfig', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Service Sites Config Data', 
    position: 1 , 
    targetElement: '_ServiceSitesConfig'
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
  _ServiceSitesConfig : redirected to composition child ZC_ServiceSitesConfig
}
