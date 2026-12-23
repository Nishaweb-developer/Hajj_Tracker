# Hajj and Umrah Tracker (SAP RAP)

A managed RAP application on SAP BTP ABAP Environment that tracks Hajj and Umrah bookings, their travellers, journey steps, and complaints. The app is built with Fiori Elements and exposed as an OData service.

> **All data in this repository is synthetic.** Names, passport numbers, dates, and bookings are invented for demonstration only. No real personal data is included.

## What it does

- Creates, edits, saves, and discards bookings with full draft handling
- Calculates the booking end date from the package duration
- Records travellers, including a head-of-family relationship
- Shows Arabic and English content, with a right-to-left layout demo

## Architecture

| Layer | Objects |
|---|---|
| Database | `zhj_bkng`, `zhj_trv`, `zhj_bk_stp`, `zhj_cmp`, `zhj_pkg`, `zhj_pkg_stp`, `zhj_prov` and their draft tables `_d` |
| Interface views | `ZI_HJ_BKNG` (root), `ZI_HJ_TRV`, `ZI_HJ_BK_STP`, `ZI_HJ_CMP` |
| Behavior | `ZI_HJ_BKNG` (managed, strict, with draft), `ZC_HJ_BKNG` (projection) |
| Class | `ZBP_HJ_BKNG` (determinations, validations, global authorisation) |
| Projection views | `ZC_HJ_BKNG`, `ZC_HJ_TRV`, `ZC_HJ_BK_STP`, `ZC_HJ_CMP` |
| Service | `ZUI_HJ_BKNG` (definition), published as OData V2 - UI |
| UI | Metadata extensions `ZC_HJ_BKNG`, `ZC_HJ_TRV` |

## Design decisions

**UUID keys.** Every transactional table uses `sysuuid_x16` as its key. A booking's travellers, steps, and complaints store the booking's UUID, so the link never depends on a display number that could clash.

**Display ID separate from the key.** `BookingId` (for example `BK-3F9A21C0`) is generated on save by the determination `SetBookingId`. It is for people to read and is not used as a key.

**Stored end date.** `end_date` is calculated once on modify, from the package duration in `zhj_pkg`, and stored. Changing the start date or package recalculates it.

**Draft handling.** Each entity has a draft table. Edit copies the saved row into the draft. Save runs PREPARE (validations), then ACTIVATE (copy to the active table). Discard deletes the draft and leaves the saved data untouched.

**Strict mode.** The behavior definitions use `strict ( 2 )` to enforce stricter checks at activation.

**Personal data (PDPL).** This project is designed with the Saudi Personal Data Protection Law (PDPL) in mind. Real personal data should not be entered into a demo system. Traveller records are kept to the minimum needed for a booking: name, date of birth, passport reference, and relationship. Any production use would need a lawful basis, a retention policy, and access controls.

## Current status

Implemented:
- Booking, traveller, step, and complaint data model with UUID keys
- Draft handling for the booking and its children
- End-date calculation
- Booking ID generation on save
- Fiori Elements list and object pages with hidden technical columns

Planned next:
- `CopyPackageSteps`: copy the package step template into each new booking's journey timeline
- `ValidateLeadTraveller`: reject a lead traveller who does not belong to the booking
- `ValidateHeadInBooking`: reject a head of family from another booking
- Arabic and English text tables for field labels
- Value helps for package and provider
- Complaint mood meter and journey timeline in the UI

## Test scenarios

1. **Create and save:** create a booking with package `UMRAH01`, save it, and check the end date is start date plus 9 days.
2. **Discard a new draft:** create a booking, click Discard Draft, and check no row remains in the active table.
3. **Edit and discard:** edit a saved booking, change its status, discard, and check the saved status is unchanged.
4. **Edit and save:** edit a saved booking, change its status, save, and check the active table holds the new value.
5. **Traveller in Arabic:** add a traveller with an Arabic name and check it is stored and displayed correctly.

## Repository layout

```
tables/       database table definitions (DDL)
views/        interface and projection CDS views
behavior/     behavior definitions (managed and projection)
classes/      behavior implementation class
metadata/     UI metadata extensions
services/     service definition
```

## Running it

1. Create a package in ABAP Development Tools on a BTP ABAP Environment, for example `ZHAJJ_TRACKER_RL`.
2. Create the objects in the order: tables, views, behavior definitions, class, projections, metadata extensions, service definition, service binding.
3. Publish the service binding and open the preview.
4. Seed the package table with two example packages, for example `UMRAH01` (10 days) and `HAJJ01` (30 days).

## Licence and contact

Educational and portfolio project. Feel free to read and learn from it. Contact: [LinkedIn](https://linkedin.com/in/sharfunisa-shajahan).
