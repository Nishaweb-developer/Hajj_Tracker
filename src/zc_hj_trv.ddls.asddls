@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking traveller (projection)'
@Metadata.allowExtensions: true
define view entity ZC_HJ_TRV
  as projection on ZI_HJ_TRV
{
  key TravellerUuid,
      BookingUuid,
      FullName,
      DateOfBirth,
      PassportRef,
      HeadTrvUuid,
      Relationship,
      _Booking : redirected to parent ZC_HJ_BKNG
}
