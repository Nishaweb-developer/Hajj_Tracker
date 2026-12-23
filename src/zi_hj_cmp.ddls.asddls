@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Guest complaint'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_HJ_CMP
  as select from zhj_cmp as Cmp
  association to parent ZI_HJ_BKNG as _Booking
    on $projection.BookingUuid = _Booking.BookingUuid
  association [0..1] to ZI_HJ_TRV as _Traveller
    on $projection.TravellerUuid = _Traveller.TravellerUuid
{
  key Cmp.complaint_uuid   as ComplaintUuid,
      Cmp.booking_uuid     as BookingUuid,
      Cmp.traveller_uuid   as TravellerUuid,
      Cmp.category         as Category,
      Cmp.description      as ComplaintText,
      Cmp.status           as Status,
      _Booking,
      _Traveller
}
