@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Master Projection View'
@Metadata.allowExtensions: true
define root view entity ZREFX_C_CONFLICTS
  provider contract transactional_query
  as projection on ZREFX_I_CONFLICTS
{
  key RequestId,
      Status,
      EmpId,
      EmpName,
      Email,
      Department,
      OrgCode,
      ReqSource,
      ConflictDate,
      ReqEntity,
      ReqRefNum,
      Priority,
      ReqTitleEn,
      ReqTitleAr,
      AddComments,
      Description,
      ClearancePurpose,
      TypeOfStudy,
      LandOwnership,
      LandClassification,
      SearchLocation,
      RequestedArea,
      Location,
      TitleDeedNum,
      GisCoordinates,
      ProjAreaRef,
      ChkSecOwned,
      ChkExistProj,
      ChkRowVerif,
      ChkTransAsset,
      ChkEminentDomain,
      ChkDistAsset,
      ChkGisConflict,
      ChkGenAsset,
      ChkOthers,
      ChkNatGrid,
      ChkAccuracy,
      ChkDocsAttached,
      DeclarationDate,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      /* Redirected Compositions */
      _Attachments  : redirected to composition child ZREFX_C_CONF_ATT,
      _WorkflowLogs : redirected to composition child ZREFX_C_CONF_WF
}
