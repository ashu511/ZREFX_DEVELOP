@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claims Info'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_CLM_VENDOR_VH as select from zrefx_claims as _Claims
{
@EndUserText.label:'Claim Id'
  key claim_id as ClaimId,
  @EndUserText.label:'Vendor Id'
  key vendorid as VendorId,
  @EndUserText.label:'Vendor Name'
  vendorname as VendorName
    
}where vendorid != ''
