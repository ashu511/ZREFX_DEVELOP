@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Previous Request Initiator ID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_PRE_INITIATOR_VH as select distinct from ZREFX_I_EMD_REQ
{
//    key RequestId,
  @EndUserText.label: 'Initiator ID'
    key InitiatorId
    
} where InitiatorId is not initial
