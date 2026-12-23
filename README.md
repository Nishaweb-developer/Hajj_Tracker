# Hajj and Umrah Tracker (SAP RAP)

A managed RAP application on SAP BTP ABAP Environment that tracks Hajj and Umrah bookings, their travellers, journey steps, and complaints. The app is built with Fiori Elements and exposed as an OData service.

> **All data in this repository is synthetic.** Names, passport numbers, dates, and bookings are invented for demonstration only. No real personal data is included.

## Demo

| Video | Topic |
|---|---|
| [Arabic input and layout](https://youtu.be/pqaiIJXkJM4) | Typing Arabic text, and the right-to-left layout of the app |
| [Draft testing, part 1](https://youtu.be/1dNIk-O3yKw) | Create, discard, and save a booking |
| [Draft testing, part 2](https://youtu.be/idqEGMSnTws) | Edit a saved booking, then discard or save |

Watch the Arabic video first for the language and layout, then the two draft videos to see how Edit, Save, and Discard change the database tables.

## Screenshots

### Service

![Service binding published](screenshots/service_binding.png)
![Service definition](screenshots/service_defintion.png)

### Behavior

![Root behavior definition](screenshots/Behaviourdef1.png)
![Projection behavior definition](screenshots/behviourdef2.png)

### Database tables

![Booking table](screenshots/databasetable_booking.png)
![Step table](screenshots/database_table_steps.png)
![Complaint table](screenshots/databasetable_complain.png)
![Package table](screenshots/database_table_package.png)
![Service provider table](screenshots/databasetable_servicepr.png)
![Traveller table](screenshots/databasetable_traveller.png)

## Architecture

| Layer | Objects |
|---|---|
| Database | `zhj_bkng`, `zhj_trv`, `zhj_bk_stp`, `zhj_cmp`, `zhj_pkg`, `zhj_pkg_stp`, `zhj_prov`, and their draft tables `_d` |
| Interface views | `ZI_HJ_BKNG` (root), `ZI_HJ_TRV`, `ZI_HJ_BK_STP`, `ZI_HJ_CMP` |
| Behavior | `ZI_HJ_BKNG` (managed, strict, with draft), `ZC_HJ_BKNG` (projection) |
| Class | `ZBP_HJ_BKNG` (determinations, validations, global authorisation) |
| Projection views | `ZC_HJ_BKNG`, `ZC_HJ_TRV`, `ZC_HJ_BK_STP`, `ZC_HJ_CMP` |
| Service | `ZUI_HJ_BKNG`, published as OData V2 - UI |
| UI | Metadata extensions `ZC_HJ_BKNG`, `ZC_HJ_TRV` |

## Draft handling

Draft is enabled on the booking and its three child entities.

1. **Edit** copies the saved row into the draft table. The saved row doesn't change.
2. **Save** runs PREPARE (validations), then ACTIVATE, which copies the draft to the active table and deletes the draft.
3. **Discard** deletes the draft and leaves the saved data untouched.

The application layers, from the browser down, are: the Fiori app, the OData service, the projection behavior, the projection views, the root behavior, the class, and the storage tables.

## Design decisions

**UUID keys.** Every transactional table uses `sysuuid_x16` as its key. A booking's travellers, steps, and complaints store the booking's UUID, so the link never depends on a display number that could clash.

**Display ID separate from the key.** `BookingId` (for example `BK-3F9A21C0`) is generated on save by the determination `SetBookingId`. It's for people to read and is not used as a key.

**Stored end date.** `end_date` is calculated on modify from the package duration in `zhj_pkg`, and stored. Changing the start date or package recalculates it.

**Strict mode.** The behavior definitions use `strict ( 2 )` to enforce stricter checks at activation.

**Personal data (PDPL).** This project is designed with the Saudi Personal Data Protection Law (PDPL) in mind. Real personal data should not be entered into a demo system. Traveller records are limited to what a booking needs: name, date of birth, passport reference, and relationship. Any production use would need a lawful basis, a retention policy, and access controls.

## Current status

Implemented:
- Booking, traveller, step, and complaint data model with UUID keys
- Draft handling for the booking and its child entities
- End-date calculation from the package duration
- Booking ID generation on save
- Fiori Elements list and object pages with hidden technical columns
- Arabic text entry and right-to-left layout

Planned next:
- `CopyPackageSteps`: copy the package step template into each new booking's journey timeline
- `ValidateLeadTraveller`: reject a lead traveller who doesn't belong to the booking
- `ValidateHeadInBooking`: reject a head of family from another booking
- Arabic and English text tables for field labels
- Value helps for package and provider
- Complaint mood meter and journey timeline in the UI

The two validations and the step copy are currently empty stubs, so they don't reject or create anything yet.

## Test scenarios

1. **Create and save:** create a booking with package `UMRAH01`, save it, and check the end date is start date plus 9 days.
2. **Discard a new draft:** create a booking, click Discard Draft, and check no row remains in the active table.
3. **Edit and discard:** edit a saved booking, change its status, discard, and check the saved status is unchanged.
4. **Edit and save:** edit a saved booking, change its status, save, and check the active table holds the new value.
5. **Traveller in Arabic:** add a traveller with an Arabic name and check it's stored and displayed correctly.

## Repository layout

```
screenshots/  screenshots used in this README
src/          ABAP source exported by abapGit (tables, views, behavior, class, metadata, service)
.abapgit.xml  abapGit configuration for this repository
README.md     this file
```

## Running it

1. Create a package in ABAP Development Tools on a BTP ABAP Environment, for example `ZHAJJ_TRACKER_RL`.
2. Create the objects in this order: tables, views, behavior definitions, class, projections, metadata extensions, service definition, service binding.
3. Publish the service binding and open the preview.
4. Seed the package table with two example packages, for example `UMRAH01` (10 days) and `HAJJ01` (30 days).

## Licence and contact

Educational and portfolio project. Feel free to read and learn from it.

Contact: [LinkedIn](https://linkedin.com/in/sharfunisa-shajahan)
