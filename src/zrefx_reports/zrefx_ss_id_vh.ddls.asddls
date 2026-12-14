@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service sites Request Id'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_SS_ID_VH as select from ZREFX_I_SRV_REQ
{
@EndUserText.label: 'Request Id'
    key RequestId
}
