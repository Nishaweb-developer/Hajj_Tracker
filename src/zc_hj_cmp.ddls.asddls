@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Guest complaint (projection)'
@Metadata.allowExtensions: true
define view entity ZC_HJ_CMP
  as projection on ZI_HJ_CMP
{
  key ComplaintUuid,
      BookingUuid,
      TravellerUuid,
      Category,
      ComplaintText,
      Status,
      _Booking   : redirected to parent ZC_HJ_BKNG
     
}
