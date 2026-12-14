@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Facility Components - Interface'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_SRV_FACCMP
  as select from zrefx_srv_faccmp
  association        to parent ZREFX_I_SRV_REQ as _SrvRequest on  $projection.RequestId = _SrvRequest.RequestId
  association [1..1] to ZREFX_I_SRV_FAC_COMP   as _FacComp    on  $projection.FacComponent = _FacComp.FacComp
                                                              and _FacComp.Language        = $session.system_language
{
  key request_id     as RequestId,
  key faccmp_id      as FaccmpId,
      fac_component  as FacComponent,
      fac_other_desc as FacOtherDesc,
      created_by     as CreatedBy,
      created_at     as CreatedAt,

      _SrvRequest,
      _FacComp
}
