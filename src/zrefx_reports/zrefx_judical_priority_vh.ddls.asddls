@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judical Priority'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_JUDICAL_Priority_VH as select  distinct   from zrefx_jrr_req
{
      @EndUserText.label:'Priority'
  key priority
} where  priority != ''
