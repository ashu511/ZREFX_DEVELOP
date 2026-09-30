@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor help for Complaints'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_COMP_VENDOR_VH
  as select distinct from zrefx_complaint as _Complants
{

  key complaint_id as ComplaintId,
  key vendorid     as VendorId,
      vendorname   as VendorName
}where vendorid != ''

