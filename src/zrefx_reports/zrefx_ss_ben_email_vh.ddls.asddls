@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benificiary Email id'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_SS_BEN_EMAIL_VH as select distinct from ZREFX_I_SRV_REQ
{
 @EndUserText.label: 'Beneficary Email'
    key BeneficiaryEmail
}
