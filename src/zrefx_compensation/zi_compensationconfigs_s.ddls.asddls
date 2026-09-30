@EndUserText.label: 'Compensation Configs Singleton'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Semantics.valueRange.maximum: '1'
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'CompensationConfig'
  }
}
define root view entity ZI_CompensationConfigs_S
  as select from I_Language
    left outer join ZREFX_CNP_CONFIG on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_CompensationConfigs as _CompensationConfigs
{
  @UI.facet: [ {
    id: 'CompensationConfigs', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Compensation Configs', 
    position: 1 , 
    targetElement: '_CompensationConfigs'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _CompensationConfigs,
  @UI.hidden: true
  max( ZREFX_CNP_CONFIG.CHANGED_AT ) as LastChangedAtMax,
  @ObjectModel.text.association: '_ABAPTransportRequestText'
  @UI.identification: [ {
    position: 1 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  cast( '' as SXCO_TRANSPORT) as TransportRequestID,
  _ABAPTransportRequestText
}
where I_Language.Language = $session.system_language
