SELECT 
    b.TotalAmount,
    r.RoomType
FROM Bookings b
INNER JOIN Rooms r ON b.RoomID = r.RoomID
INNER JOIN Payments p ON b.BookingID = p.BookingID
WHERE p.PaymentMode = 'Card';