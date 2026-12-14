@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conflicts Master Interface View'
define root view entity ZREFX_I_CONFLICTS
  as select from zrefx_conflicts as Conflicts
  composition [0..*] of ZREFX_I_CONF_ATT as _Attachments
  composition [0..*] of ZREFX_I_CONF_WF  as _WorkflowLogs
{
  key request_id            as RequestId,
      status                as Status,
      emp_id                as EmpId,
      emp_name              as EmpName,
      email                 as Email,
      department            as Department,
      org_code              as OrgCode,
      req_source            as ReqSource,
      conflict_date         as ConflictDate,
      req_entity            as ReqEntity,
      req_ref_num           as ReqRefNum,
      priority              as Priority,
      req_title_en          as ReqTitleEn,
      req_title_ar          as ReqTitleAr,
      add_comments          as AddComments,
      description           as Description,
      clearance_purpose     as ClearancePurpose,
      type_of_study         as TypeOfStudy,
      land_ownership        as LandOwnership,
      land_classification   as LandClassification,
      search_location       as SearchLocation,
      requested_area        as RequestedArea,
      location              as Location,
      title_deed_num        as TitleDeedNum,
      gis_coordinates       as GisCoordinates,
      proj_area_ref         as ProjAreaRef,
      chk_sec_owned         as ChkSecOwned,
      chk_exist_proj        as ChkExistProj,
      chk_row_verif         as ChkRowVerif,
      chk_trans_asset       as ChkTransAsset,
      chk_eminent_domain    as ChkEminentDomain,
      chk_dist_asset        as ChkDistAsset,
      chk_gis_conflict      as ChkGisConflict,
      chk_gen_asset         as ChkGenAsset,
      chk_others            as ChkOthers,
      chk_nat_grid          as ChkNatGrid,
      chk_accuracy          as ChkAccuracy,
      chk_docs_attached     as ChkDocsAttached,
      declaration_date      as DeclarationDate,

      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      /* Compositions */
      _Attachments,
      _WorkflowLogs
}
