@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Complaint Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_COMP_ID_VH as select from zrefx_complaint as _Complants

{
    @EndUserText.label:'Complaint Id'
    key complaint_id as ComplaintId   
}
