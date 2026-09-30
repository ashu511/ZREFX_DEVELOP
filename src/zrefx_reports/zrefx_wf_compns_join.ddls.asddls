@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Compensation WF Inner Join'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZREFX_WF_COMPNS_JOIN as select from ZREFX_I_WF_COMPNS     as _Compns
    inner join   ZREFX_I_WF_COMPNS_MAX as _MaxStep on  _Compns.CompensationId = _MaxStep.CompensationId
                                                   and _Compns.StepCount      = _MaxStep.StepCount
  association to ZREFX_I_COMPENSATION as _Compensation on $projection.CompensationId = _Compensation.CompensationId
{
  key _Compns.CompensationId,
//  key _Compns.LogUuid,
      _Compns.WfInstanceId,
      _Compns.StepCount,
      _Compns.ApprovalStep,
      _Compns.ApprovalStepDesc,
      _Compns.ApproverEmail,
      _Compns.CurrentStatus,
      _Compns.CurrentOwner,
      _Compns.CurrentOwnerDesig,
      _Compns.OrganizationField,
      _Compns.Comments,
      _Compns.Region,
      _Compns.SubmissionFromDate,
      _Compns.SubmissionToDate,
      _Compns.DecisionOutcome,
      _Compns.SlaStatus,
      _Compns.DaysOpen,
      _Compns.SettlementStatus,
      _Compns.PostingFromDate,
      _Compns.PostingToDate,
      _Compns.PaymentStatus,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      _Compns.ApprovedAmount,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      _Compns.PostedAmount,
      _Compns.CurrencyCode,
      _Compns.AccountDocNo,
      _Compns.PaymentDate,
      _Compns.AgingFromDate,
      _Compns.AgingToDate,
      _Compns.EscalationFlag,

      /* Associations */
      _Compensation
}
