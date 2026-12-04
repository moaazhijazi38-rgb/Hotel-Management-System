USE HotelManagementSystem;
GO

-- =============================================
-- المستوى 1: الجداول المرجعية والأساسية (Lookup & Independent)
-- =============================================

INSERT INTO Departments (DepartmentName, Description) VALUES
(N'الإدارة العامة', N'الإشراف العام وإدارة عمليات الفندق'),
(N'الاستقبال والحجوزات', N'استقبال النزلاء وإدارة الحجوزات وتسجيل الدخول والخروج'),
(N'الصيانة والهندسة', N'صيانة الغرف والمرافق والأنظمة الكهربائية والتكييف'),
(N'التدبير الفندقي', N'تنظيف وتجهيز الغرف والمرافق العامة'),
(N'المحاسبة والمالية', N'إدارة المدفوعات والفواتير والرواتب');

INSERT INTO RoomStatus (Status) VALUES
(N'Available'),
(N'Occupied'),
(N'Under Maintenance'),
(N'Cleaning');

INSERT INTO RoomType (Type, MaxCapacity, PricePerNight) VALUES
(N'Standard Single', 1, 60.00),
(N'Standard Double', 2, 95.00),
(N'Deluxe Room', 2, 140.00),
(N'Executive Suite', 4, 250.00),
(N'Presidential Suite', 6, 450.00);

INSERT INTO DiscountType (Type) VALUES
(N'Percentage'),
(N'Fixed Amount');

INSERT INTO BookingStatus (Status) VALUES
(N'Confirmed'),
(N'Checked-In'),
(N'Checked-Out'),
(N'Cancelled');

INSERT INTO MaintenanceStatus (Status) VALUES
(N'Pending'),
(N'In Progress'),
(N'Completed'),
(N'Cancelled');

INSERT INTO Priorities (Priority) VALUES
(N'Low'),
(N'Medium'),
(N'High'),
(N'Urgent');

INSERT INTO AdditionalServices (ServiceName, Description, Price) VALUES
(N'توصيل من المطار', N'سيارة خاصة من وإلى المطار', 35.00),
(N'بوفيه إفطار', N'إفطار صباحي مفتوح للشخص الواحد', 15.00),
(N'سبا ومساج', N'جلسة مساج واسترخاء لمدة 60 دقيقة', 80.00),
(N'غسيل وكي ملابس', N'خدمة تنظيف وكي سريعة للغرفة', 20.00),
(N'عشاء خدمة غرف', N'وجبة عشاء كاملة تصل للغرفة', 45.00),
(N'خروج متأخر', N'تمديد موعد الخروج حتى الساعة 6 مساءً', 50.00);

INSERT INTO Technicians (FullName, Phone, Specialization, IsActive) VALUES
(N'خالد العلي', '0933112233', N'سباكة وتمديدات صحية', 1),
(N'طارق منصور', '0944223344', N'تكييف وتبريد', 1),
(N'سامي الخطيب', '0955334455', N'كهرباء وإلكترونيات', 1),
(N'مازن الحلبي', '0966445566', N'نجارة وصيانة عامة', 0);

INSERT INTO Guests (FullName, PassportNumber, DateOfBirth, Gender, Phone, Email, Address) VALUES
(N'أحمد السالم', 'P1002341', '1990-05-14', 'M', '0911111111', 'ahmad.salem@email.com', N'دمشق - المزة'),
(N'سارة المحمد', 'P1002342', '1994-08-22', 'F', '0922222222', 'sara.m@email.com', N'حلب - الشهباء'),
(N'عمر الشامي', 'P1002343', '1985-11-03', 'M', '0933333333', 'omar.shami@email.com', N'عمان - الأردن'),
(N'لينا الحسن', 'P1002344', '1998-02-19', 'F', '0944444444', 'lina.hasan@email.com', N'حمص - الحمرا'),
(N'كريم يوسف', 'P1002345', '1988-07-30', 'M', '0955555555', 'karim.y@email.com', N'اللاذقية - الزراعة'),
(N'نور الهدى زيدان', 'P1002346', '1996-04-12', 'F', '0966666666', 'nour.z@email.com', N'بيروت - لبنان'),
(N'باسل عبد الله', 'P1002347', '1982-09-25', 'M', '0977777777', 'basel.a@email.com', N'دمشق - أبو رمانة'),
(N'دانا خوري', 'P1002348', '1999-12-01', 'F', '0988888888', 'dana.k@email.com', N'طرطوس - الكورنيش');
GO

-- =============================================
-- المستوى 2: الموظفين (على 3 دفعات للهرم الإداري)، أكواد الخصم، والغرف
-- =============================================

-- 1. المدير العام (ManagerID = NULL) -> ID = 1
INSERT INTO Employees (FullName, Phone, Email, JobTitle, Salary, HireDate, IsActive, DepartmentID, ManagerID) VALUES
(N'وائل الدمشقي', '0910000001', 'wael.gm@hotel.com', N'المدير العام', 2500.00, '2020-01-10', 1, 1, NULL);

-- 2. مدراء الأقسام (يديرهم المدير العام ID = 1) -> IDs = 2, 3, 4
INSERT INTO Employees (FullName, Phone, Email, JobTitle, Salary, HireDate, IsActive, DepartmentID, ManagerID) VALUES
(N'رامي حداد', '0910000002', 'rami.frontdesk@hotel.com', N'مدير الاستقبال', 1400.00, '2021-03-15', 1, 2, 1),
(N'فادي نصار', '0910000003', 'fadi.maint@hotel.com', N'مدير الصيانة', 1350.00, '2021-06-01', 1, 3, 1),
(N'منى عيسى', '0910000004', 'mona.finance@hotel.com', N'مديرة المحاسبة', 1500.00, '2022-02-20', 1, 5, 1);

-- 3. الموظفين (يديرهم مدراء الأقسام) -> IDs = 5, 6, 7, 8
INSERT INTO Employees (FullName, Phone, Email, JobTitle, Salary, HireDate, IsActive, DepartmentID, ManagerID) VALUES
(N'يزن قاسم', '0910000005', 'yazan.rec@hotel.com', N'موظف استقبال', 700.00, '2023-05-10', 1, 2, 2),
(N'رغد شحادة', '0910000006', 'raghad.rec@hotel.com', N'موظفة استقبال', 720.00, '2023-08-01', 1, 2, 2),
(N'محمود بركات', '0910000007', 'mahmoud.acc@hotel.com', N'محاسب', 850.00, '2024-01-15', 1, 5, 4),
(N'زياد طالب', '0910000008', 'ziad.rec@hotel.com', N'موظف استقبال سابق', 650.00, '2022-09-01', 0, 2, 2);

INSERT INTO PromoCodes (Code, Description, DiscountTypeID, DiscountValue, StartDate, EndDate, MaxUsageLimit, IsActive) VALUES
('WELCOME10', N'خصم ترحيبي 10% للنزلاء الجدد', 1, 10.00, '2026-01-01', '2026-12-31', 100, 1),
('SUMMER25', N'خصم صيفي ثابت بقيمة 25 دولار', 2, 25.00, '2026-06-01', '2026-09-30', 50, 0),
('VIP20', N'خصم خاص 20% لعملاء VIP', 1, 20.00, '2026-01-01', '2026-12-31', 30, 1),
('WINTER50', N'عرض الشتاء خصم 50 دولار', 2, 50.00, '2026-11-01', '2027-02-28', 40, 1);

INSERT INTO Rooms (Floor, RoomTypeID, RoomStatusID, RoomNumber) VALUES
(1, 1, 1, 101), -- Standard Single (60) - Available
(1, 1, 3, 102), -- Standard Single (60) - Under Maintenance
(1, 2, 2, 103), -- Standard Double (95) - Occupied
(2, 2, 1, 201), -- Standard Double (95) - Available
(2, 3, 2, 202), -- Deluxe Room (140) - Occupied
(2, 3, 4, 203), -- Deluxe Room (140) - Cleaning
(3, 4, 1, 301), -- Executive Suite (250) - Available
(3, 4, 3, 302), -- Executive Suite (250) - Under Maintenance
(4, 5, 1, 401), -- Presidential Suite (450) - Available
(4, 3, 1, 402); -- Deluxe Room (140) - Available (بدون حجوزات لاختبار LEFT JOIN)
GO

-- =============================================
-- المستوى 3: الحجوزات وطلبات الصيانة
-- =============================================

INSERT INTO Bookings (EmployeeID, GuestID, RoomID, CheckInDate, CheckOutDate, InitialNights, InitialTotalAmount, PromoCodeID, DiscountAmount, BookingStatusID) VALUES
(5,    1, 1, '2026-10-01', '2026-10-04', 3, 180.00, 1,    18.00, 3), -- ID 1: منتهي + خصم 10%
(NULL, 2, 5, '2026-10-05', '2026-10-10', 5, 700.00, 3,   140.00, 3), -- ID 2: أونلاين + منتهي + خصم 20%
(6,    3, 7, '2026-10-12', '2026-10-15', 3, 750.00, NULL,  0.00, 3), -- ID 3: منتهي بدون خصم
(5,    1, 9, '2026-11-01', '2026-11-03', 2, 900.00, 4,    50.00, 3), -- ID 4: حجز ثاني لأحمد (جناح رئاسي)
(NULL, 4, 4, '2026-11-10', '2026-11-14', 4, 380.00, NULL,  0.00, 3), -- ID 5: أونلاين + منتهي (سيبقى عليه رصيد 30$)
(6,    5, 3, '2026-12-01', '2026-12-05', 4, 380.00, 1,    38.00, 2), -- ID 6: نزيل مقيم حالياً
(5,    6, 5, '2026-12-02', '2026-12-06', 4, 560.00, NULL,  0.00, 2), -- ID 7: نزيل مقيم حالياً
(NULL, 2, 7, '2026-12-15', '2026-12-18', 3, 750.00, 4,    50.00, 1), -- ID 8: حجز مؤكد مستقبلي لسارة
(6,    7, 6, '2026-11-20', '2026-11-22', 2, 280.00, NULL,  0.00, 4), -- ID 9: حجز ملغي
(5,    3, 4, '2026-11-25', '2026-11-28', 3, 285.00, 1,    28.50, 3); -- ID 10: منتهي (بدون تقييم)

INSERT INTO MaintenanceRequests (RoomID, TechnicianID, IssueDescription, ReportDate, PriorityID, MaintenanceStatusID, CompletionDate, MaintenanceCost, Notes) VALUES
(1, 1,    N'تسريب مياه بسيط في الحمام',       '2026-10-05', 3, 3, '2026-10-06', 45.00, N'تم تبديل الأنبوب'),
(4, 2,    N'صوت مزعج في وحدة التكييف',        '2026-11-15', 2, 3, '2026-11-16', 85.00, N'تنظيف المروحة وتبديل مكثف'),
(2, 3,    N'انقطاع الكهرباء عن مقابس الغرفة', '2026-12-01', 4, 2, NULL,         NULL,  N'جاري فحص القاطع الرئيسي'),
(8, NULL, N'قفل الباب الإلكتروني لا يقرأ البطاقة', '2026-12-03', 4, 1, NULL,    NULL,  NULL),
(6, 2,    N'إعادة برمجة جهاز التحكم بالتلفاز', '2026-11-23', 1, 3, '2026-11-23', 0.00,  N'صيانة سريعة بدون قطع غيار');
GO

-- =============================================
-- المستوى 4: الخدمات الإضافية، الخروج، والمدفوعات
-- =============================================

INSERT INTO BookingServices (BookingID, AdditionalServiceID, RequestDate, Quantity, TotalPrice) VALUES
(1, 2, '2026-10-02', 3,  45.00), -- 3 إفطار
(2, 1, '2026-10-05', 1,  35.00), -- توصيل مطار
(2, 3, '2026-10-07', 2, 160.00), -- 2 سبا
(3, 5, '2026-10-13', 2,  90.00), -- 2 عشاء
(3, 4, '2026-10-14', 1,  20.00), -- غسيل ملابس
(4, 1, '2026-11-01', 1,  35.00), -- توصيل مطار
(4, 3, '2026-11-02', 2, 160.00), -- 2 سبا
(4, 2, '2026-11-02', 4,  60.00), -- 4 إفطار
(6, 2, '2026-12-02', 2,  30.00), -- 2 إفطار لحجز مقيم حالياً
(7, 5, '2026-12-03', 1,  45.00); -- عشاء لحجز مقيم حالياً

INSERT INTO CheckOuts (BookingID, ActualCheckOutDate, ActualNights, InspectionNotes, AdditionalCharges, FinalTotalAmount) VALUES
(1,  '2026-10-04', 3, NULL,                            0.00,  207.00),
(2,  '2026-10-10', 5, N'الغرفة بحالة ممتازة',           0.00,  755.00),
(3,  '2026-10-15', 3, N'كسر كوب زجاجي في الميني بار',  15.00,  875.00),
(4,  '2026-11-03', 2, NULL,                            0.00, 1105.00),
(5,  '2026-11-14', 4, N'تأخير في تسليم المفتاح',       30.00,  410.00),
(10, '2026-11-28', 3, NULL,                            0.00,  256.50);

INSERT INTO Payments (BookingID, PaymentDate, AmountPaid, PaymentMethod, PaymentType, Notes) VALUES
(1,  '2026-10-01',  100.00, N'Credit Card',   N'Deposit',      N'عربون عند الوصول'),
(1,  '2026-10-04',  107.00, N'Cash',          N'Final Payment', NULL),
(2,  '2026-10-05',  755.00, N'Credit Card',   N'Full Payment', N'دفع إلكتروني كامل'),
(3,  '2026-10-12',  400.00, N'Bank Transfer', N'Deposit',      NULL),
(3,  '2026-10-15',  475.00, N'Credit Card',   N'Final Payment', N'شامل الخدمات والرسوم'),
(4,  '2026-11-01', 1105.00, N'Credit Card',   N'Full Payment', NULL),
(5,  '2026-11-10',  380.00, N'Cash',          N'Deposit',      N'متبقي 30 دولار رسوم تأخير'),
(6,  '2026-12-01',  150.00, N'Cash',          N'Deposit',      NULL),
(7,  '2026-12-02',  200.00, N'Credit Card',   N'Deposit',      NULL),
(8,  '2026-12-03',  200.00, N'Bank Transfer', N'Deposit',      N'تأكيد حجز مستقبلي'),
(10, '2026-11-28',  256.50, N'Cash',          N'Full Payment', NULL);
GO

-- =============================================
-- المستوى 5: التقييمات (Reviews)
-- =============================================

INSERT INTO Reviews (CheckOutID, Rating, Comment, ReviewDate, ManagementResponse, ResponseDate) VALUES
(1, 5, N'إقامة رائعة والغرفة نظيفة جداً',          '2026-10-05', N'شكراً لك، نسعد دائماً بزيارتك',              '2026-10-06'),
(2, 4, N'السبا ممتاز لكن سرعة الواي فاي متوسطة',   '2026-10-11', N'تم تحديث الشبكة بالطابق الثاني، نعتذر منك', '2026-10-12'),
(3, 3, N'الجناح فخم لكن خدمة الغرف تأخرت قليلاً',  '2026-10-16', NULL,                                          NULL),
(4, 5, NULL,                                       '2026-11-04', NULL,                                          NULL),
(5, 2, N'التكييف كان يصدر صوتاً مزعجاً بالليل',    '2026-11-15', N'تم إرسال الصيانة وإصلاح المكيف بالكامل',    '2026-11-16');
GO
