@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judical Initiator Id'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_JUDICAL_INIT_ID_VH as select distinct from   zrefx_jrr_req
{
@EndUserText.label: 'Initiator ID'
    key initiator_id
} where initiator_id != ''
