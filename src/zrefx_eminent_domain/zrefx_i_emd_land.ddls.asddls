@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Land - Base View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_I_EMD_LAND
  as select from zrefx_emd_land as Land
  association to parent ZREFX_I_EMD_REQ as _Request on $projection.RequestId = _Request.RequestId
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

      _Request
}
