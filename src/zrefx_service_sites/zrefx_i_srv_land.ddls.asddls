@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Sites Land Details Interface'
define view entity ZREFX_I_SRV_LAND as select from zrefx_srv_land
  association to parent ZREFX_I_SRV_REQ as _SrvRequest on $projection.RequestId = _SrvRequest.RequestId
{
  key request_id          as RequestId,
  key land_id             as LandId,
      land_name           as LandName,
      location_name       as LocationName,
      gis_project_id      as GisProjectId,
      gis_location        as GisLocation,
      accepted_flag       as AcceptedFlag,
      priority_level      as PriorityLevel,
      @Semantics.amount.currencyCode: 'Currency'
      estimated_cost      as EstimatedCost,
      @Semantics.amount.currencyCode: 'Currency'
      compensation_amount as CompensationAmount,
      currency            as Currency,
      @Semantics.user.createdBy: true
      created_by          as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at          as CreatedAt,

      _SrvRequest
}
