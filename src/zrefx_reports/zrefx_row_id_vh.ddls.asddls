@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Complaint Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_ROW_ID_VH
  as select from zrefx_row as _Row

{
@EndUserText.label:'Request Id'
  key request_id as RequestId
}
