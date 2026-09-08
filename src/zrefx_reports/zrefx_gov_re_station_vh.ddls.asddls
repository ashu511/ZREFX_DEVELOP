@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Station type'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_GOV_RE_STATION_VH
  as select distinct from zrefx_gl
{
  key   request_id  as RequestId,
        stationtype as StationType
}


//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Station types'
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//serviceQuality: #X,
//sizeCategory: #S,
//dataClass: #MIXED
//}
//define view entity ZREFX_GOV_RE_STATION_VH
//  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: ' ZREFX_DO_GL_STATION_TYPE' )
//{
//      @UI.hidden: true
//  key domain_name,
//      @UI.hidden: true
//  key value_position,
//      @Semantics.language: true
//      @UI.hidden: true
//  key language,
//
//      value_low as Value,
//      @Semantics.text: true
//      text      as Description
//}
//where
//  language = $session.system_language
