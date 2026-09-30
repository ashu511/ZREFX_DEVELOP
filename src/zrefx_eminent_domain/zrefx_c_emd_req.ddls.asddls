@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Eminent Domain Request - Projection'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZREFX_C_EMD_REQ
  provider contract transactional_query
  as projection on ZREFX_I_EMD_REQ
{
  key RequestId,
      @ObjectModel.text.element: [ 'StatusDescription' ]
      Statuscode,
      @ObjectModel.text.element: ['EmdTypeDesc']
      EmdType,

      NoSuitableLand,
      ProposalRejected,

      SeReqNo,
      SeReqStatus,
      SeRejReason,

      GovReqNo,
      GovReqStatus,
      GovRejReason,

      RowReqNo,
      RowReqStatus,
      RowRejReason,

      Remarks,

      ReqOrgCode,
      ReqOrgDesc,
      ProjectName,

      @ObjectModel.text.element: [ 'CityDescription' ]
      City,
      OtherCity,

      ConfirmInformation,
      ConfirmEligibility,
      ConsentDate,

      ReBusinessAreaDiv,

      InitiatorId,
      InitiatorOrganization,
      InitiatorOrgTxt,
      InitiatorOrgTxtAr,
      InitiatorFullName,
      InitiatorFullNameAr,
      EmployeeNumber,
      EmailAddress,
      ContactNumber,

      CreatedBy,
      CreatedAt,

      /* Exposed Text Fields for UI5 read operations */
      _EmdType.EmdTypeDesc as EmdTypeDesc,
      _City.City           as CityDescription,
      _Status.Description  as StatusDescription,

      /* Associations */
      _Attachments  : redirected to composition child ZREFX_C_EMD_REQATT,
      _WorkflowInfo : redirected to composition child ZREFX_C_EMD_WF,
      _EmdType,
      _City,
      _Status
}
