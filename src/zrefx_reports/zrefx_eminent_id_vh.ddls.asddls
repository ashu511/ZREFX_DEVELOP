@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Eminnent ID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_ID_VH as select from ZREFX_I_EMD_REQ
{
@EndUserText.label: 'Request Id'
    key RequestId
}
