/*
Nếu bạn dùng cấu trúc WHERE room_id NOT IN (SELECT room_id FROM Bookings)
Nếu trong Bookings có chỉ 1 dòng room_id = NULL, tập so sánh sẽ là:

NOT IN (101, 102, NULL, 105, ...)

Điều kiện trên tương đương:
room_id != 101
AND room_id != 102
AND room_id != NULL
AND ...

Nhưng:
room_id != NULL  →  UNKNOWN (không phải TRUE)

=> Toàn bộ biểu thức AND có một vế UNKNOWN → kết quả không phải TRUE
=> SQL chỉ giữ dòng khi điều kiện = TRUE
 Kết quả: lọc hết → trả về 0 dòng

NOT IN sẽ sai hoàn toàn nếu subquery chứa NULL.
 Vì vậy, giải pháp an toàn là:
Loại NULL khỏi subquery,chuyển sang LEFT JOIN hoặc NOT EXISTS
*/

SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;