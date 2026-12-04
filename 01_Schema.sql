-- =====================================================================
-- Hotel Management & Maintenance System — Database Schema
-- 19 Normalized Tables | SQL Server (T-SQL)
-- =====================================================================

CREATE DATABASE HotelManagementSystem;
GO

USE HotelManagementSystem;
GO

-- =====================================================================
-- 1. Lookup & Independent Tables
-- =====================================================================

CREATE TABLE RoomType (
    RoomTypeID    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Type          NVARCHAR(50)      NOT NULL,
    MaxCapacity   TINYINT           NOT NULL CHECK (MaxCapacity > 0),
    PricePerNight FLOAT             NOT NULL CHECK (PricePerNight > 0)
);
GO

CREATE TABLE RoomStatus (
    RoomStatusID  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Status        NVARCHAR(30)      NOT NULL
);
GO

CREATE TABLE BookingStatus (
    BookingStatusID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Status          NVARCHAR(50)      NOT NULL
);
GO

CREATE TABLE DiscountType (
    DiscountTypeID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Type           NVARCHAR(50)      NOT NULL
);
GO

CREATE TABLE MaintenanceStatus (
    MaintenanceStatusID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Status              NVARCHAR(30)      NOT NULL
);
GO

CREATE TABLE Priorities (
    PriorityID    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Priority      NVARCHAR(30)      NOT NULL
);
GO

CREATE TABLE Departments (
    DepartmentID   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    DepartmentName NVARCHAR(50)      NOT NULL,
    Description    NVARCHAR(100)     NULL
);
GO

CREATE TABLE AdditionalServices (
    AdditionalServiceID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ServiceName         NVARCHAR(50)      NOT NULL,
    Description         NVARCHAR(100)     NOT NULL,
    Price               FLOAT             NOT NULL CHECK (Price > 0)
);
GO

CREATE TABLE Technicians (
    TechnicianID   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName       NVARCHAR(100)     NOT NULL,
    Phone          NVARCHAR(20)      NOT NULL,
    Specialization NVARCHAR(30)      NOT NULL,
    IsActive       BIT               NOT NULL DEFAULT (1)
);
GO

CREATE TABLE Guests (
    GuestID        INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName       NVARCHAR(100)     NOT NULL,
    PassportNumber NVARCHAR(20)      NOT NULL UNIQUE,
    DateOfBirth    DATE              NOT NULL,
    Gender         CHAR(1)           NOT NULL CHECK (Gender = 'F' OR Gender = 'M'),
    Phone          NVARCHAR(20)      NOT NULL UNIQUE,
    Email          NVARCHAR(60)      NOT NULL UNIQUE,
    Address        NVARCHAR(50)      NULL
);
GO

-- =====================================================================
-- 2. Core Entities
-- =====================================================================

CREATE TABLE Rooms (
    RoomID       INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Floor        TINYINT           NOT NULL,
    RoomTypeID   INT               NOT NULL REFERENCES RoomType(RoomTypeID),
    RoomStatusID INT               NOT NULL REFERENCES RoomStatus(RoomStatusID),
    RoomNumber   INT               NOT NULL UNIQUE
);
GO

CREATE TABLE Employees (
    EmployeeID   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName     NVARCHAR(100)     NOT NULL,
    Phone        NVARCHAR(30)      NOT NULL,
    Email        NVARCHAR(100)     NOT NULL UNIQUE,
    JobTitle     NVARCHAR(100)     NOT NULL,
    Salary       DECIMAL(10, 2)    NOT NULL CHECK (Salary > 0),
    HireDate     DATE              NOT NULL,
    IsActive     BIT               NOT NULL DEFAULT (1),
    DepartmentID INT               NOT NULL REFERENCES Departments(DepartmentID),
    ManagerID    INT               NULL     REFERENCES Employees(EmployeeID)
);
GO

CREATE TABLE PromoCodes (
    PromoCodeID    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Code           VARCHAR(20)       NOT NULL UNIQUE,
    Description    NVARCHAR(100)     NOT NULL,
    DiscountTypeID INT               NOT NULL REFERENCES DiscountType(DiscountTypeID),
    DiscountValue  DECIMAL(10, 2)    NOT NULL CHECK (DiscountValue > 0),
    StartDate      DATE              NOT NULL,
    EndDate        DATE              NOT NULL,
    MaxUsageLimit  INT               NOT NULL CHECK (MaxUsageLimit > 0),
    IsActive       BIT               NOT NULL DEFAULT (1),
    CHECK (StartDate <= EndDate)
);
GO

-- =====================================================================
-- 3. Operations, Billing, Feedback & Maintenance
-- =====================================================================

CREATE TABLE Bookings (
    BookingID          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    EmployeeID         INT               NULL     REFERENCES Employees(EmployeeID),
    GuestID            INT               NOT NULL REFERENCES Guests(GuestID),
    RoomID             INT               NOT NULL REFERENCES Rooms(RoomID),
    CheckInDate        DATE              NOT NULL,
    CheckOutDate       DATE              NOT NULL,
    InitialNights      INT               NOT NULL CHECK (InitialNights > 0),
    InitialTotalAmount DECIMAL(10, 2)    NOT NULL CHECK (InitialTotalAmount >= 0),
    PromoCodeID        INT               NULL     REFERENCES PromoCodes(PromoCodeID),
    DiscountAmount     DECIMAL(10, 2)    NOT NULL DEFAULT (0) CHECK (DiscountAmount >= 0),
    BookingStatusID    INT               NOT NULL REFERENCES BookingStatus(BookingStatusID),
    CHECK (CheckOutDate > CheckInDate)
);
GO

CREATE TABLE BookingServices (
    BookingServiceID    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    BookingID           INT               NOT NULL REFERENCES Bookings(BookingID),
    AdditionalServiceID INT               NOT NULL REFERENCES AdditionalServices(AdditionalServiceID),
    RequestDate         DATE              NOT NULL DEFAULT (GETDATE()),
    Quantity            INT               NOT NULL CHECK (Quantity > 0),
    TotalPrice          DECIMAL(10, 2)    NOT NULL CHECK (TotalPrice > 0)
);
GO

CREATE TABLE Payments (
    PaymentID     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    BookingID     INT               NOT NULL REFERENCES Bookings(BookingID),
    PaymentDate   DATE              NOT NULL DEFAULT (GETDATE()),
    AmountPaid    DECIMAL(10, 2)    NOT NULL CHECK (AmountPaid > 0),
    PaymentMethod NVARCHAR(100)     NOT NULL,
    PaymentType   NVARCHAR(200)     NOT NULL,
    Notes         NVARCHAR(200)     NULL
);
GO

CREATE TABLE CheckOuts (
    CheckOutID         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    BookingID          INT               NOT NULL UNIQUE REFERENCES Bookings(BookingID),
    ActualCheckOutDate DATE              NOT NULL DEFAULT (GETDATE()),
    ActualNights       INT               NOT NULL CHECK (ActualNights > 0),
    InspectionNotes    NVARCHAR(200)     NULL,
    AdditionalCharges  DECIMAL(10, 2)    NOT NULL DEFAULT (0) CHECK (AdditionalCharges >= 0),
    FinalTotalAmount   DECIMAL(10, 2)    NOT NULL CHECK (FinalTotalAmount >= 0)
);
GO

CREATE TABLE Reviews (
    ReviewID           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CheckOutID         INT               NOT NULL UNIQUE REFERENCES CheckOuts(CheckOutID),
    Rating             TINYINT           NOT NULL CHECK (Rating >= 1 AND Rating <= 5),
    Comment            NVARCHAR(200)     NULL,
    ReviewDate         DATE              NOT NULL DEFAULT (GETDATE()),
    ManagementResponse NVARCHAR(200)     NULL,
    ResponseDate       DATE              NULL,
    CHECK (ResponseDate >= ReviewDate)
);
GO

CREATE TABLE MaintenanceRequests (
    MaintenanceRequestID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    RoomID               INT               NOT NULL REFERENCES Rooms(RoomID),
    TechnicianID         INT               NULL     REFERENCES Technicians(TechnicianID),
    IssueDescription     NVARCHAR(200)     NOT NULL,
    ReportDate           DATE              NOT NULL DEFAULT (GETDATE()),
    PriorityID           INT               NOT NULL REFERENCES Priorities(PriorityID),
    MaintenanceStatusID  INT               NOT NULL REFERENCES MaintenanceStatus(MaintenanceStatusID),
    CompletionDate       DATE              NULL,
    MaintenanceCost      DECIMAL(10, 2)    NULL     CHECK (MaintenanceCost >= 0),
    Notes                NVARCHAR(200)     NULL,
    CHECK (CompletionDate >= ReportDate)
);
GO
