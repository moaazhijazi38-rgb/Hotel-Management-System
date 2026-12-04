# Hotel Management & Maintenance System — SQL Server Database

A comprehensive relational database designed and implemented from scratch using **Microsoft SQL Server (T-SQL)**. The system models end-to-end hotel operations across **19 normalized tables**, covering room inventory, guest bookings, promo codes, additional services, multi-installment payments, check-out inspections, guest reviews, employee hierarchy, and room maintenance workflows.

![SQL Server](https://img.shields.io/badge/Database-SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-0078D4?style=flat)
![SSMS](https://img.shields.io/badge/Tool-SSMS-5C2D91?style=flat)

---

## Database Schema (ERD)

![Database Diagram](<img width="2052" height="1152" alt="Hotel Management System" src="https://github.com/user-attachments/assets/c42e7a8b-34f7-47aa-9757-ced7b3c68f8e" />
)

---

## Key Design Highlights

* **3NF Normalization (19 Tables):** Separated lookup entities (`RoomStatus`, `RoomType`, `BookingStatus`, `DiscountType`, `MaintenanceStatus`, `Priorities`) from transactional tables to eliminate redundancy and maintain consistency.
* **Strict 1-to-1 Relationships:** Enforced via `UNIQUE` + `NOT NULL` foreign keys between `Bookings` → `CheckOuts` and `CheckOuts` → `Reviews`, ensuring each stay can only be checked out and reviewed once.
* **Self-Referencing Organizational Hierarchy:** Modeled multi-level management inside `Employees` via `ManagerID` referencing `EmployeeID` (allowing `NULL` for top-level management).
* **Business-Driven Optionality (`NULL` vs `NOT NULL`):**
  * `Bookings.EmployeeID` allows `NULL` to support self-service online bookings.
  * `Bookings.PromoCodeID` allows `NULL` when no discount is applied.
  * `MaintenanceRequests.TechnicianID` allows `NULL` for newly reported, unassigned issues.
* **Data Integrity & Constraints:** Implemented `PRIMARY KEY`, `FOREIGN KEY`, `IDENTITY`, `DEFAULT` (`GETDATE()`), `UNIQUE` business rules (`PassportNumber`, `RoomNumber`, `PromoCodes.Code`, `Employees.Email`), and `CHECK` constraints including cross-column validations (e.g., `Rating BETWEEN 1 AND 5`, `ResponseDate >= ReviewDate`).

---

## System Modules (19 Tables)

| Module | Tables |
| :--- | :--- |
| **Core Operations & Bookings** | `Guests`, `Rooms`, `RoomType`, `RoomStatus`, `Bookings`, `BookingStatus`, `CheckOuts` |
| **Billing, Services & Discounts** | `Payments`, `AdditionalServices`, `BookingServices`, `PromoCodes`, `DiscountType` |
| **HR & Administration** | `Departments`, `Employees` |
| **Maintenance Management** | `Technicians`, `MaintenanceRequests`, `MaintenanceStatus`, `Priorities` |
| **Guest Feedback** | `Reviews` |

---

## Project Structure

```text
Hotel-Management-System-SQL/
├── 01_Schema.sql            # DDL script creating the database, 19 tables, relationships & constraints
├── 02_SeedData.sql          # Realistic multi-level test dataset covering edge cases (NULLs, balances, zero-demand items)
├── 03_Reports.sql           # 8 analytical & operational T-SQL queries
├── diagrams/
│   └── DatabaseDiagram.png  # SSMS Database Diagram showcasing all 19 tables and keys
└── README.md                # Project documentation
