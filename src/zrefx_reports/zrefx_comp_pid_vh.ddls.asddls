@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project Id for Complaint'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_COMP_PID_VH
  as select from zrefx_complaint
{
@EndUserText.label: 'Complaint ID'
  key   complaint_id,
  @EndUserText.label: 'Project ID'
  key   projectid,
  @EndUserText.label: 'Project Name'
        projectname
}where projectid != ' '
