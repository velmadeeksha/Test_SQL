-- Project: Hotel Database Management
-- Author: Deeksha
USE master;
GO
DROP DATABASE IF EXISTS HotelDatabasemanagement1;
GO
CREATE DATABASE HotelDatabasemanagement1;
GO
USE HotelDatabasemanagement1;
GO

Create Table Guests (
GuestID int PRIMARY KEY ,
FullName Varchar(100) ,
Phone Varchar(15) Unique ,
City Varchar(50)
);
Create Table Rooms (
RoomID int PRIMARY KEY,
RoomType Varchar(20) CHECK (RoomType IN ('Single', 'Double', 'Suite')),
PricePerNight Decimal(10,2),
Status Varchar(20) Default 'Available' 
);
CREATE TABLE Bookings (
BookingID int IDENTITY(1,1) PRIMARY KEY,
GuestID int Foreign key references Guests(GuestID),
RoomID int Foreign Key references Rooms(RoomID),
CheckIn DATE ,
CheckOut DATE ,
TotalAmount Decimal(10,2)
);
Create Table Payments (
PaymentID int IDENTITY(1,1) primary key ,
BookingID int Foreign key references Bookings(BookingID),
PaymentDate DATE DEFAULT GETDATE(),
PaymentMode Varchar(20)
);
Insert into Guests (GuestID,FullName, Phone, City) Values
(1,'Deeksha', '9876543210', 'Hyd'),
(2,'Priya', '9123456780', 'Mumbai'),
(3,'rashmi', '9988776655', 'Delhi');

Insert into Rooms (RoomID, RoomType, PricePerNight, Status) Values
(101, 'Single', 2000.00, 'Occupied'),
(102, 'Double', 3500.00, 'Available'),
(201, 'Suite', 6000.00, 'Occupied'),
(202, 'Double', 3500.00, 'Available');
Insert into Bookings (GuestID, RoomID, CheckIn, CheckOut, TotalAmount) Values
(1, 101, '2026-12-01', '2026-12-04', 6000.00),
(2, 201, '2026-12-02', '2026-12-05', 18000.00);
Insert into Payments (BookingID, PaymentMode) Values
(1, 'UPI'),
(2, 'Card');
--usecase1
select RoomID, RoomType, PricePerNight
FROM Rooms
Where Status = 'Available' AND RoomType = 'Double'
Order BY PricePerNight ;
--usecase2
Select g.FullName, g.Phone, r.RoomID, r.RoomType, b.CheckOut
FROM Bookings b
join Guests g ON b.GuestID = g.GuestID
join Rooms r ON b.RoomID = r.RoomID;
--usecase3
Select
b.BookingID,
g.FullName,
DATEDIFF(DAY, b.CheckIn, b.CheckOut) AS TotalNights,
(DATEDIFF(DAY, b.CheckIn, b.CheckOut) * r.PricePerNight) AS CalculatedBill
FROM Bookings b
join Guests g ON b.GuestID = g.GuestID
join Rooms r ON b.RoomID = r.RoomID;
--usecase4
UPDATE Rooms
SET Status = 'Available'
WHERE RoomID = 101;
--usecase5
SELECT
r.RoomType,
COUNT(b.BookingID) AS TotalBookings,
SUM(b.TotalAmount) AS TotalRevenue
FROM Bookings b
JOIN Rooms r ON b.RoomID = r.RoomID
GROUP BY r.RoomType;




