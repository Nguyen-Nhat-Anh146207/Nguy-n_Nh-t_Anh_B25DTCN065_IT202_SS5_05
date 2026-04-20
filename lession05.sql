CREATE DATABASE lession05;
USE lession05;

CREATE TABLE Users (
    id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    total_orders INT
);

INSERT INTO Users (id, customer_name, total_orders) VALUES
(1, 'Nguyễn Văn Anh', 650),    -- Nhóm Kim Cương
(2, 'Trần Thị Bình', 120),     -- Nhóm Vàng
(3, 'Lê Văn Cường', 45),       -- Nhóm Bạc
(4, 'Phạm Minh Đức', NULL),    -- Khách mới trạng thái null
(5, 'Hoàng Lan Chi', 500);     -- Cận trên nhóm Vàng
/*Tôi sử dụng hàm COALESCE(total_orders, 0). Hàm này sẽ kiểm tra giá trị của cột:
Nếu total_orders có giá trị, nó sẽ giữ nguyên giá trị đó.
Nếu total_orders là NULL, nó sẽ tự động coi đó là 0.
Điều này đảm bảo những khách hàng mới đăng ký sẽ luôn rơi vào nhóm 'Bạc' thay vì bị lỗi hoặc biến mất khỏi danh sách gửi email.*/
SELECT 
    customer_name AS Ten_Khach_Hang,
    CASE 
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;