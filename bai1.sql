use demoss2 ;

-- 1. Tạo bảng
CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    city NVARCHAR(50),
    total_price DECIMAL(18, 2),
    status VARCHAR(20),
    booking_date DATE
);

-- 2. Chèn dữ liệu mẫu
INSERT INTO Bookings (id, city, total_price, status, booking_date) VALUES
(1, N'Đà Nẵng', 2000000, 'COMPLETED', '2024-01-01'),
(2, N'Đà Nẵng', 3000000, 'COMPLETED', '2024-01-02'),
(3, N'Nha Trang', 1500000, 'COMPLETED', '2024-01-03'),
(4, N'Nha Trang', 1500000, 'COMPLETED', '2024-01-04'),
(5, N'TP.HCM', 10000000, 'COMPLETED', '2024-01-05'),
(6, N'Đà Nẵng', 1000000, 'CANCELLED', '2024-01-06'),
(7, N'Hà Nội', 0, 'COMPLETED', '2024-01-07'),
(8, N'Nha Trang', 500000, 'PENDING', '2024-01-08'),
(9, N'TP.HCM', 5000000, 'COMPLETED', '2024-01-09'),
(10, N'Hà Nội', 2500000, 'COMPLETED', '2024-01-10');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city	
HAVING SUM(total_price) > 0;


-- bị lỗi ở sum(total_price) > 0 . viết ở where bị sai (where k kếp hợp với toàn tử some đc). nếu mình muốn xắp xếp theo nhóm thì phải dùng having sau khi đã group by 