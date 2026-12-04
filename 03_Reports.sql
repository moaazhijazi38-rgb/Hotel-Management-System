-- =============================================
-- Query 1
-- =============================================
SELECT 
    Rooms.RoomNumber,
    Rooms.Floor,
    RoomType.Type,
    RoomType.MaxCapacity,
    RoomType.PricePerNight,
    RoomStatus.Status
FROM Rooms
INNER JOIN RoomType 
    ON Rooms.RoomTypeID = RoomType.RoomTypeID
INNER JOIN RoomStatus 
    ON Rooms.RoomStatusID = RoomStatus.RoomStatusID
WHERE Status = 'Available'
ORDER BY PricePerNight;
GO

-- =============================================
-- Query 2
-- =============================================
SELECT 
    Bookings.BookingID,
    Guests.FullName,
    Rooms.RoomNumber,
    BookingStatus.Status,
    ISNULL(Employees.FullName, N'حجز أونلاين') AS Employee,
    ISNULL(PromoCodes.Code, N'بدون خصم') AS Code
FROM Bookings
INNER JOIN Rooms 
    ON Bookings.RoomID = Rooms.RoomID
LEFT OUTER JOIN PromoCodes 
    ON Bookings.PromoCodeID = PromoCodes.PromoCodeID
INNER JOIN BookingStatus 
    ON Bookings.BookingStatusID = BookingStatus.BookingStatusID
LEFT OUTER JOIN Employees 
    ON Bookings.EmployeeID = Employees.EmployeeID
INNER JOIN Guests 
    ON Bookings.GuestID = Guests.GuestID;
GO

-- =============================================
-- Query 3
-- =============================================
SELECT 
    AdditionalServices.ServiceName,
    ISNULL(SUM(BookingServices.Quantity), N'0') AS TotalQuantity,
    ISNULL(SUM(BookingServices.TotalPrice), N'0') AS TotalPrices
FROM AdditionalServices
LEFT JOIN BookingServices 
    ON AdditionalServices.AdditionalServiceID = BookingServices.AdditionalServiceID
GROUP BY AdditionalServices.ServiceName
ORDER BY TotalPrices DESC;
GO

-- =============================================
-- Query 4
-- =============================================
SELECT 
    Bookings.BookingID,
    Guests.FullName,
    CheckOuts.FinalTotalAmount,
    ISNULL(SUM(Payments.AmountPaid), '0') AS TotalAmountPaid,
    (FinalTotalAmount - SUM(Payments.AmountPaid)) AS RemainingAmount
FROM Guests
INNER JOIN Bookings 
    ON Guests.GuestID = Bookings.GuestID
LEFT JOIN Payments 
    ON Bookings.BookingID = Payments.BookingID
INNER JOIN CheckOuts 
    ON Bookings.BookingID = CheckOuts.BookingID
GROUP BY 
    Bookings.BookingID,
    Guests.FullName,
    CheckOuts.FinalTotalAmount
HAVING (FinalTotalAmount - SUM(Payments.AmountPaid)) > 0;
GO

-- =============================================
-- Query 5
-- =============================================
SELECT 
    Guests.FullName,
    COUNT(Guests.FullName) AS CountInitials,
    SUM(Bookings.InitialNights) AS TotalInitialNights
FROM Bookings
INNER JOIN Guests 
    ON Bookings.GuestID = Guests.GuestID
GROUP BY Guests.FullName
HAVING COUNT(Guests.FullName) > 1
ORDER BY TotalInitialNights DESC;
GO

-- =============================================
-- Query 6
-- =============================================
SELECT 
    FullName,
    JobTitle,
    Salary,
    IsActive
FROM Employees
WHERE IsActive = '1'
  AND Salary > (
      SELECT AVG(Salary) AS AvgSalary
      FROM Employees
      WHERE IsActive = '1'
  );
GO

-- =============================================
-- Query 7
-- =============================================
SELECT 
    Technicians.TechnicianID,
    Technicians.FullName,
    Technicians.Specialization,
    ISNULL(SUM(MaintenanceRequests.MaintenanceCost), '0') AS TotalMaintenanceCost,
    COUNT(MaintenanceRequests.MaintenanceRequestID) AS CountMaintenanceRequests
FROM Technicians
LEFT JOIN MaintenanceRequests 
    ON Technicians.TechnicianID = MaintenanceRequests.TechnicianID
GROUP BY 
    Technicians.TechnicianID,
    Technicians.FullName,
    Technicians.Specialization
ORDER BY TotalMaintenanceCost DESC;
GO

-- =============================================
-- Query 8
-- =============================================
SELECT 
    Guests.FullName,
    Rooms.RoomNumber,
    ISNULL(Reviews.Comment, N'بدون تعليق') AS Comment,
    Reviews.ReviewDate,
    Reviews.Rating
FROM Guests
INNER JOIN Bookings 
    ON Guests.GuestID = Bookings.GuestID
INNER JOIN Rooms 
    ON Bookings.RoomID = Rooms.RoomID
INNER JOIN CheckOuts 
    ON Bookings.BookingID = CheckOuts.BookingID
INNER JOIN Reviews 
    ON CheckOuts.CheckOutID = Reviews.CheckOutID
WHERE Reviews.ManagementResponse IS NULL
ORDER BY Rating;
GO
