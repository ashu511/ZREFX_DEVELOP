@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Root View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}

define root view entity ZREFX_I_LANDAUDIT
  as select from zrefx_land_audit
  composition [0..*] of ZREFX_I_LAND     as _Land
  composition [0..*] of ZREFX_I_LAND_ATT as _Attachments
  composition [0..*] of ZREFX_I_LAND_WF  as _Workflow
{
  key land_audit_id      as LandAuditId,
      rebdprno           as Rebdprno,
      bukrs              as Bukrs,
      rebdbeno           as Rebdbeno,
      audit_date         as AuditDate,
      requester          as Requester,
      approver           as Approver,
      status             as Status,
      request_date       as RequestDate,
      approved_date      as ApprovedDate,
      lastchangedat      as LastChangedAt,
      locallastchangedat as LocalLAstChangedAt,

      divisionid         as DivisionId,
      landauditemail     as LandauditEmail,
      landauditnameen    as Landauditname_En,
      landauditnamear    as Landauditname_Ar,
      requesteremail     as RequesterEmail,
      requesternameen    as Requestername_En,
      requesternamear    as Requestername_Ar,
      revieweremail      as ReviewerEmail,
      reviewernamear     as Reviewername_Ar,
      reviewernameen     as Reviewername_En,
      focalemail         as Focal_Email,
      focalnamear        as FocalName_ar,
      focalnameen        as Focalname_En,

      _Land,
      _Attachments,
      _Workflow
}
