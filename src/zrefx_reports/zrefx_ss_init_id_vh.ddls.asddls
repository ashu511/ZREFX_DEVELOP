@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Initiator Value help for Service Sites'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_SS_INIT_ID_VH
  as select distinct from ZREFX_I_SRV_REQ
{
      @EndUserText.label: 'Initiator Id'
  key InitiatorId
}
