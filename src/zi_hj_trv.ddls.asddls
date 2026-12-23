@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking traveller'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_HJ_TRV
  as select from zhj_trv as Trv
  association to parent ZI_HJ_BKNG as _Booking
    on $projection.BookingUuid = _Booking.BookingUuid
  association [0..1] to ZI_HJ_TRV as _Head
    on  $projection.BookingUuid = _Head.BookingUuid
    and $projection.HeadTrvUuid = _Head.TravellerUuid
{
  key Trv.traveller_uuid   as TravellerUuid,
      Trv.booking_uuid     as BookingUuid,
      Trv.full_name        as FullName,
      Trv.date_of_birth    as DateOfBirth,
      Trv.passport_ref     as PassportRef,
      Trv.head_trv_uuid    as HeadTrvUuid,
      Trv.relationship     as Relationship,
      _Booking,
      _Head
}
