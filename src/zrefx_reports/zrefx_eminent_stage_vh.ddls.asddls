@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stage gate no for  Eminent'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_STAGE_VH as select distinct from ZREFX_I_EMD_REQ
{
//    key RequestId,
@EndUserText.label: 'StageGate Project No'
    key StageGateProjectNo
    
} where StageGateProjectNo is not initial
