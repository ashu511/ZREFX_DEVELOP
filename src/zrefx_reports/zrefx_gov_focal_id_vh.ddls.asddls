@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Focal id for GOV'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GOV_FOCAL_ID_VH
  as select from zrefx_gl
{
  key  request_id           as RequestID,
  key  req_focal_point      as REQFocalPoint,
       req_focal_point_name as REQFocalPointName
}
