-- 1. BẪY LOGIC NOT IN VÀ NULL
/*

Ví dụ:

SELECT room_id
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id
    FROM Bookings
);

Nếu bảng Bookings có dữ liệu:

room_id
1
2
NULL

Thì điều kiện sẽ trở thành:

room_id NOT IN (1, 2, NULL)

Tương đương:

room_id != 1
AND room_id != 2
AND room_id != NULL

Trong SQL:
So sánh với NULL:
= NULL
!= NULL

đều trả về UNKNOWN.

Khi biểu thức chứa UNKNOWN:
=> Điều kiện WHERE không còn TRUE

Kết quả:
Database có thể trả về 0 dòng.

*/

-- 2. GIẢI PHÁP AN TOÀN
/*

Cách an toàn nhất:
Dùng LEFT JOIN + IS NULL

Ý tưởng:
- Lấy tất cả phòng từ Rooms
- LEFT JOIN sang Bookings
- Nếu phòng chưa từng được đặt:
  dữ liệu từ Bookings sẽ là NULL

=> Đây là "Phòng Chết"

Ưu điểm:
- Không bị lỗi NULL
- Dễ đọc
- Hiệu năng tốt
- An toàn hơn NOT IN

*/

-- 3. CODE SQL TỐI ƯU
SELECT
    r.room_id,
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b
ON r.room_id = b.room_id
WHERE b.room_id IS NULL;