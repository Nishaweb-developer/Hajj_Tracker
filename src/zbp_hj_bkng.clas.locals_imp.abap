CLASS lhc_Booking DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR Booking RESULT result.

    METHODS CalculateEndDate FOR DETERMINE ON MODIFY
       keys FOR Booking~CalculateEndDate.

    METHODS CopyPackageSteps FOR DETERMINE ON SAVE
       keys FOR Booking~CopyPackageSteps.

    METHODS SetBookingId FOR DETERMINE ON SAVE
       keys FOR Booking~SetBookingId.

    METHODS ValidateLeadTraveller FOR VALIDATE ON SAVE
       keys FOR Booking~ValidateLeadTraveller.

ENDCLASS.

CLASS lhc_Booking IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD CalculateEndDate.
  ENDMETHOD.

  METHOD CopyPackageSteps.
  ENDMETHOD.

  METHOD SetBookingId.
  ENDMETHOD.

  METHOD ValidateLeadTraveller.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_Traveller DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS ValidateHeadInBooking FOR VALIDATE ON SAVE
       keys FOR Traveller~ValidateHeadInBooking.

ENDCLASS.

CLASS lhc_Traveller IMPLEMENTATION.

  METHOD ValidateHeadInBooking.
  ENDMETHOD.

ENDCLASS.
