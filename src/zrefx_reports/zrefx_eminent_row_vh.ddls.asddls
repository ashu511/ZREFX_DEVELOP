@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for ROW in Eminent'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_ROW_VH as select from ZREFX_I_EMD_REQ
{
@EndUserText.label: 'Request Id'
    key RequestId,
    @EndUserText.label: 'ROW Request No'
    key RowReqNo
    
} where RowReqNo is not initial and EmdType = 'RW'
