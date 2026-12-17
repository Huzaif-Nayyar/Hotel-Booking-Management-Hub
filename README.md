# Hotel Booking Management Hub

A database-driven desktop application for managing hotel operations, built with **C++17**, **Qt Widgets** and **Microsoft SQL Server**.

Developed as the 1st-semester project for *Introduction to Information and Communication Technology (ICT) Lab*.

## Overview

Hotel Booking Management Hub models real-world hospitality operations across multiple hotel branches. It brings room inventory, guest records, reservations, staff, maintenance, extra services and payments into one desktop interface, backed by a normalized SQL Server database.

## Features

- **Dashboard:** 8 live KPIs (total hotels, total rooms, available / occupied / maintenance rooms, active bookings, total revenue, today's revenue), the 10 latest bookings, and a hotel filter (one hotel or all hotels).
- **6 modules:** Dashboard, Staff Management, Hotels & Rooms, Guest Management, Booking Management, and Services & Billing.
- **Full CRUD:** 10 Add/Edit dialogs, double-click to edit, and Delete-key removal with a confirmation prompt.
- **Search:** live search across Staff, Guests and Bookings using parameterized queries.
- **Database-level business rules:** a trigger only allows a `Confirmed` booking on a room whose status is `Available`, and foreign keys block deleting records that are still in use.

## Database

- Microsoft SQL Server, database name `hotelhub`
- 10 tables in Third Normal Form (3NF): Hotel, Staff, Room_Types, Rooms, Guests, Bookings, Services, Booking_Services, Payments, Maintenance
- 4 views: `vw_BookingDetails`, `vw_HotelRoomDetails`, `vw_MaintenanceDetails`, `vw_PaymentDetails`
- Stored procedures for all inserts, updates and deletes (`sp_Add*`, `sp_Update*`, `sp_Delete*`)
- Trigger: `trg_Bookings_RequireAvailableRoom`
- 2,000+ records for testing and search-speed comparison

## Tech Stack

| Layer | Technology |
|---|---|
| Language | C++ |
| UI framework | Qt Widgets, Qt Designer |
| Build system | qmake (Qt Creator) |
| Database | Microsoft SQL Server |
| Connection | Qt SQL module (QODBC) with ODBC Driver 18 |

## Getting Started

## Screenshots

### Dashboard & Hotel Filtering
[screenshots/01-dashboard-all-hotels.png]
[screenshots/02-dashboard-hotel-filter.png]
[screenshots/03-dashboard-filtered-view.png]

### Hotels & Rooms
[screenshots/04-hotels-tab.png]
[screenshots/05-rooms-tab.png]

### Management Modules
[screenshots/06-guest-management.png]
[screenshots/07-booking-management.png]
[screenshots/08-services-tab.png]
[screenshots/09-payments-tab.png]
[screenshots/10-staff-management.png]

### CRUD Dialogs & Confirmations
[screenshots/11-add-hotel-dialog.png]
[screenshots/12-edit-room-dialog.png]
[screenshots/13-delete-confirmation.png]
### Requirements

- Qt (with Qt Creator and the Qt SQL module)
- Microsoft SQL Server and SQL Server Management Studio (SSMS)
- ODBC Driver 18 for SQL Server

### Setup

1. **Create the database.** Open the script in the `sql/` folder in SSMS and run it. It creates the `hotelhub` database with its tables, views, stored procedures, trigger and sample data.
2. **Open the project.** Open the `.pro` file in Qt Creator and select a kit.
3. **Set your connection details.** In the source code, update the database connection settings (server name, database, username and password) to match your own SQL Server. Do not commit real passwords to the repository.
4. **Build and run** the project from Qt Creator.

## Project Structure

```
Hotel-Booking-Management-Hub/
├── src/            C++ source files, headers and .ui forms
├── sql/            Database script
├── docs/           Project report, ERD and UML diagrams
├── screenshots/    Application screenshots
└── README.md
```

## Authors

- Huzaif Nayyar
- Hassan Riaz Hashmi

**Instructor:** Mr. Zulqarnain Arshad
**Course:** Introduction to Information and Communication Technology (Lab)
