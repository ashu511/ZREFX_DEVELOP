@EndUserText.label: 'Judicial Rulings Configuration Table Sin'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Semantics.valueRange.maximum: '1'
define root view entity ZI_JudicialRulingsConf_S
  as select from I_Language
    left outer join ZREFX_JRR_CFG on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_JudicialRulingsConf as _JudicialRulingsConf
{
  key 1 as SingletonID,
  _JudicialRulingsConf,
  max( ZREFX_JRR_CFG.CHANGED_AT ) as LastChangedAtMax,
  cast( '' as SXCO_TRANSPORT) as TransportRequestID,
  _ABAPTransportRequestText
}
where I_Language.Language = $session.system_language
