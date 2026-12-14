@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Facility Components - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_SRV_FACCMP
  as projection on ZREFX_I_SRV_FACCMP
{
  key RequestId,
  key FaccmpId,
      FacComponent,

      @ObjectModel.text.element: ['FacComponentDesc']
      _FacComp.FacCompDesc as FacComponentDesc,

      FacOtherDesc,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ,
      _FacComp
}
