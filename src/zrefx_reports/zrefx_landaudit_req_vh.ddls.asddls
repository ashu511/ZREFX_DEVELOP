@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'REquester id for land audit'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_LANDAUDIT_REQ_VH as select distinct from zrefx_land_audit
{
//    key land_audit_id  as LandAuditId,
@EndUserText.label: 'Requester'
    key requester as Requester

}
