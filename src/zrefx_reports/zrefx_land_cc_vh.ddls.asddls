@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Land Audit CC'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_LAND_CC_VH as select  distinct from ZREFX_I_LAND_REP
{
    key Bukrs as CompanyCode
//    key LandAuditId,
//    Landno as LandNo


}
