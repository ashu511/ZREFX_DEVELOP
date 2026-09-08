@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Focal Id'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_ROW_FOCAL_ID_VH
  as select from zrefx_row as _Row
{
  key request_id           as RequestId,
  key req_focal_point      as FocalPoint,
      req_focal_point_name as FocalPointName
}
