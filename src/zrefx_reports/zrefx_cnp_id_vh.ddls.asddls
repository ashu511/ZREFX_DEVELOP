@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Compensation ID VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_CNP_ID_VH as select from zrefx_compns
{
@EndUserText.label:'Compensation Id'
    key compns_id as CompensationID
}
