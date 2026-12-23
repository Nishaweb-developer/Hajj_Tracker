@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Hajj Umrah booking (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_HJ_BKNG
  provider contract transactional_query
  as projection on ZI_HJ_BKNG
{
  key BookingUuid,
      BookingId,
      PackageId,
      DurationDays,
      StartDate,
      EndDate,
      Status,
      FamilyBooking,
      LeadTravellerUuid,
      LastChanged,
     
      _Traveller : redirected to composition child ZC_HJ_TRV,
      _Step      : redirected to composition child ZC_HJ_BK_STP,
      _Complaint : redirected to composition child ZC_HJ_CMP
      
}


