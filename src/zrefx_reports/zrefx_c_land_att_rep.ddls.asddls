@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Land Audit Attachment'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZREFX_C_LAND_ATT_REP as projection on ZREFX_I_LAND_ATT_REP
{
    key LandAuditId,
    key AttachmentId,
@UI.hidden: true    
    Dmsid,
//    Documenttype,
//    Documentname,
//    Category,
    Filename,
//    Mediatype,
    Mimetype,
//    Content,
@Semantics.largeObject: {
      mimeType: 'Mimetype',
      fileName: 'Filename',
      contentDispositionPreference: #ATTACHMENT
    }
    
@ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_REFX_AUDIT_DMS_DOWNLOAD'

    virtual Content : abap.rawstring( 0 ),
//    Notes,
//    CreatedBy,
//    CreatedAt,
//    LastChangedAt,
//    LocalLastChangedAt,
    /* Associations */
     _LandAudit : redirected to parent ZREFX_C_LANDAUDIT_REP
}
