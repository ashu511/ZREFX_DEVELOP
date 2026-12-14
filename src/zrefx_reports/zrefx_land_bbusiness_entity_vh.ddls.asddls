@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_LAND_BBUSINESS_ENTITY_VH as select distinct from ZREFX_I_LAND_REP
{
 
    key Bukrs as CompanyCode,
    key Rebdbeno as BusinessEntity

}
