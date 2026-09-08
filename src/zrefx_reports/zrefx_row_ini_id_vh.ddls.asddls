@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Complaint Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_ROW_INI_ID_VH
  as select from zrefx_row as _Row

{
  key request_id           as RequestId,
  key initiatorid          as InitiatorId,
      initiatorfullname    as InitiatorFullName,
      initiatorfullname_ar as InitiatorFullNameAr

}
