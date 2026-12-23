@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking journey step (projection)'
@Metadata.allowExtensions: true
define view entity ZC_HJ_BK_STP
  as projection on ZI_HJ_BK_STP
{
  key StepUuid,
      BookingUuid,
      StepSeq,
      StepName,
      PlannedDate,
      StepStatus,
      _Booking : redirected to parent ZC_HJ_BKNG
}
