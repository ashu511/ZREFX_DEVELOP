@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for WBS in GL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GL_WBS_VH   as select from zrefx_gl

{
@EndUserText.label:'Request Id'
  key request_id   as RequestId,
    @EndUserText.label:'WBS Number'
      wbsprojectno as WBSNumber
}
where
  wbsprojectno != ''
