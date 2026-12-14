@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approver for Land Audit report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_LANDAUDIT_APP_VH as select distinct from zrefx_land_audit
{
 //   key land_audit_id  as LandAuditId,
 @EndUserText.label: 'Approver'
    key approver as Approver

}
