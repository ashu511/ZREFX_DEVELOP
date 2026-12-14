@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Init Org'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_EMINENT_INIT_ORG_VH as select distinct from zrefx_emd_req
{
    @EndUserText.label: 'Initiator Organization'
  key  initiatororganization,
   @EndUserText.label: 'Initiator Org Text'
      initiator_org_txt_ar
} where initiatororganization != ''
