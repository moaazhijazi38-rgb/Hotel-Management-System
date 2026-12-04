# Hotel Management & Maintenance System — SQL Server Database

A comprehensive relational database designed and implemented from scratch using **Microsoft SQL Server (T-SQL)**. The system models end-to-end hotel operations across **19 normalized tables**, covering room inventory, guest bookings, promo codes, additional services, multi-installment payments, check-out inspections, guest reviews, employee hierarchy, and room maintenance workflows.

![SQL Server](https://img.shields.io/badge/Database-SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-0078D4?style=flat)
![SSMS](https://img.shields.io/badge/Tool-SSMS-5C2D91?style=flat)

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


Hotel-Management-System-SQL/
├── 01_Schema.sql            # DDL script creating the database, 19 tables, relationships & constraints
├── 02_SeedData.sql          # Realistic multi-level test dataset covering edge cases (NULLs, balances, zero-demand items)
├── 03_Reports.sql           # 8 analytical & operational T-SQL queries
├── diagrams/
│   └── DatabaseDiagram.png  # SSMS Database Diagram showcasing all 19 tables and keys
└── README.md                # Project documentation

---

## Analytical Reports (`03_Reports.sql`)

The reporting script includes 8 practical T-SQL queries utilizing `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, `ISNULL`, aggregate functions, and subqueries:

1. **Available Rooms Report:** Lists all currently available rooms with their type, capacity, and nightly rate ordered from lowest to highest price.
2. **Comprehensive Bookings Overview:** Displays all bookings alongside guest, room, status, assigned employee (or online booking label), and applied promo code.
3. **Additional Services Revenue Report:** Calculates total quantity sold and total revenue per service, including services with zero demand.
4. **Outstanding Financial Balances:** Identifies checked-out bookings with unpaid remaining balances by comparing final invoices against total payments.
5. **Repeat Guests Analysis:** Finds returning guests with more than one booking and ranks them by total booked nights.
6. **Above-Average Salaries (Subquery):** Retrieves active employees earning more than the average salary of all active staff.
7. **Technicians Performance & Maintenance Costs:** Summarizes total assigned requests and maintenance costs per technician, including unassigned or inactive staff.
8. **Pending Management Reviews:** Lists guest reviews awaiting a management response, prioritized from lowest to highest rating.

---

## How to Run

1. Open **SQL Server Management Studio (SSMS)** and connect to your SQL Server instance.
2. Execute `01_Schema.sql` to create the `HotelManagementSystem` database and all 19 tables.
3. Execute `02_SeedData.sql` to populate the tables with sample operational data.
4. Execute `03_Reports.sql` to run the analytical queries and inspect the results.

---

## Author

**Moaaz Hijazi**  
GitHub: [@moaazhijazi38-rgb](https://github.com/moaazhijazi38-rgb)
