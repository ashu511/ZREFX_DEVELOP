@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for NS in Eminent'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_NS_VH as select from ZREFX_I_EMD_REQ
{
@EndUserText.label: 'Request Id'
    key RequestId,
    @EndUserText.label: 'GOV Request No'
    key GovReqNo
    
} where GovReqNo is not initial and EmdType = 'NS'
