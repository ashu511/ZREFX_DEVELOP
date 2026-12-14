@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Land Details Projection'
@Metadata.allowExtensions: true
define view entity ZREFX_C_SRV_LAND as projection on ZREFX_I_SRV_LAND
{
  key RequestId,
  key LandId,
      LandName,
      LocationName,
      GisProjectId,
      GisLocation,
      AcceptedFlag,
      PriorityLevel,
      EstimatedCost,
      CompensationAmount,
      Currency,
      CreatedBy,
      CreatedAt,

      /* Associations */
      _SrvRequest : redirected to parent ZREFX_C_SRV_REQ
}
