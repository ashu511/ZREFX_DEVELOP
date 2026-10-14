@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Land - Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_C_EMD_LAND
  as projection on ZREFX_I_EMD_LAND
{
  key RequestId,
  key LandId,
      LandName,
      LocationName,
      GisProjectId,
      GisLocation,
      AcceptedFlag,
      PriorityLevel,

      @Semantics.amount.currencyCode: 'Currency'
      EstimatedCost,
      @Semantics.amount.currencyCode: 'Currency'
      CompensationAmount,
      Currency,

      CreatedBy,
      CreatedAt,

      /* Associations */
      _Request : redirected to parent ZREFX_C_EMD_REQ
}
