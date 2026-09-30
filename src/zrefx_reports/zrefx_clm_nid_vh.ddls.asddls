@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claim National id''s'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_CLM_NID_VH as select from zrefx_claims
{
@EndUserText.label:'Claim Id'
     key claim_id,
@EndUserText.label: 'National Id'     
  key   national_id

}where national_id != ''
