@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Eminnent WBS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_WBS_VH as select distinct from ZREFX_I_EMD_REQ
{
//    key RequestId,
@EndUserText.label: 'WBS Project No'
    key WbsProjectNo
    
} where WbsProjectNo is not initial 
