@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Initiater Id for GOV Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GOV_INI_ID_VH
  as select from zrefx_gl
{
  key request_id        as RequestId,
  key initiatorid       as InitiaterId,
      initiatorfullname as InitiaterName
}
