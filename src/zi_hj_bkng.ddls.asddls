@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Hajj Umrah booking (root)'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_HJ_BKNG
  as select from zhj_bkng as Booking
  left outer to one join zhj_pkg as Pkg
    on Booking.package_id = Pkg.package_id
  composition [0..*] of ZI_HJ_TRV    as _Traveller
  composition [0..*] of ZI_HJ_BK_STP as _Step
  composition [0..*] of ZI_HJ_CMP    as _Complaint
{

  key Booking.booking_uuid     as BookingUuid,
      Booking.booking_id       as BookingId,
      Booking.package_id       as PackageId,
      Pkg.duration_days        as DurationDays,
      Booking.start_date       as StartDate,
      Booking.end_date       as EndDate,
      Booking.status           as Status,
      Booking.is_family        as FamilyBooking,
      Booking.lead_trv_uuid    as LeadTravellerUuid,
      @Semantics.systemDateTime.lastChangedAt: true
      Booking.last_changed     as LastChanged,
      _Traveller,
      _Step,
      _Complaint
      
    
}
