@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Land Audit ID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_LANDAUDIT_ID_VH as select from zrefx_land_audit
{
@EndUserText.label: 'Land Audit Id'
    key land_audit_id  as LandAuditId

}
