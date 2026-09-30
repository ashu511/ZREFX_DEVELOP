@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'National Id for Complaint'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_COMP_NID_VH
  as select from zrefx_complaint
{
@EndUserText.label:'Complaint Id'
     key complaint_id,
@EndUserText.label: 'National Id'     
  key   national_id
} where national_id != ''
