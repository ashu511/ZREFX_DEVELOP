@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judical City'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_JUDICAL_CITY_VH as select distinct from zrefx_jrr_req
{
@EndUserText.label: 'City'
    key city
} where city != ''
