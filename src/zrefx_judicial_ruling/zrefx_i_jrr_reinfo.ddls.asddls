@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Judicial Rulings - Real Estate Info Interface'
define view entity ZREFX_I_JRR_REINFO
  as select from zrefx_jrr_reinfo
  association to parent ZREFX_I_JRR_REQ       as _JrrRequest on $projection.RequestId = _JrrRequest.RequestId
  association [0..1] to ZREFX_I_JRR_REINFO_VH as _ReInfoVH   on $projection.InfoCode  = _ReInfoVH.InfoCode
{
  key request_id as RequestId,
  key reinfo_id  as ReinfoId,
      info_code  as InfoCode,
      other_desc as OtherDesc,
      @Semantics.user.createdBy: true
      created_by as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at as CreatedAt,

      _JrrRequest,
      _ReInfoVH
}
