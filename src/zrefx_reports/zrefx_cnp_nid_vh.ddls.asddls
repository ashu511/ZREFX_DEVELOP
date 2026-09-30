@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'National Id for Compensation'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_CNP_NID_VH as select from zrefx_compns
{
@EndUserText.label:'Compensation Id'
    key compns_id,
    @EndUserText.label:'National Id'
    key national_id
}where national_id != ''
