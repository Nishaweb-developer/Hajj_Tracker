@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking journey step'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_HJ_BK_STP
  as select from zhj_bk_stp as Stp
  association to parent ZI_HJ_BKNG as _Booking
    on $projection.BookingUuid = _Booking.BookingUuid
{
  key Stp.step_uuid        as StepUuid,
      Stp.booking_uuid     as BookingUuid,
      Stp.step_seq         as StepSeq,
      Stp.step_name        as StepName,
      Stp.planned_date     as PlannedDate,
      Stp.step_status      as StepStatus,
      _Booking
}
