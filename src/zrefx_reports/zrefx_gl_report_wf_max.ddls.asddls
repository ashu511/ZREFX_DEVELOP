@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GL Report WF max record'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GL_REPORT_WF_MAX 
as select from zrefx_gl_workin
{
  key request_id,
  key    max( stepcount ) as StepCount
}
group by
  request_id;
