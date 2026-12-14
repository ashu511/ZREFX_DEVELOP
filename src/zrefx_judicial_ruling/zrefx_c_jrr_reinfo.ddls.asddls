@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Real Estate Info Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_JRR_REINFO
  as projection on ZREFX_I_JRR_REINFO
{
  key RequestId,
  key ReinfoId,

      @ObjectModel.text.element: ['InfoCodeDesc']
      InfoCode,
      _ReInfoVH.InfoCodeDesc as InfoCodeDesc,

      OtherDesc,
      CreatedBy,
      CreatedAt,

      _JrrRequest : redirected to parent ZREFX_C_JRR_REQ,
      _ReInfoVH
}
