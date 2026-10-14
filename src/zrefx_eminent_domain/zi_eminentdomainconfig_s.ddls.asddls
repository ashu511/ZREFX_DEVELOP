@EndUserText.label: 'Eminent Domain Config Data Singleton'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Semantics.valueRange.maximum: '1'
define root view entity ZI_EminentDomainConfig_S
  as select from I_Language
    left outer join ZREFX_EMD_CONFIG on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_EminentDomainConfig as _EminentDomainConfig
{
  key 1 as SingletonID,
  _EminentDomainConfig,
  max( ZREFX_EMD_CONFIG.CHANGED_AT ) as LastChangedAtMax,
  cast( '' as SXCO_TRANSPORT) as TransportRequestID,
  _ABAPTransportRequestText
}
where I_Language.Language = $session.system_language
