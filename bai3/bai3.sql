USE session3_btvn;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT DEFAULT 0,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),         
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), 
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'),  
('Đỗ Văn F', '', 'Hà Nội', '2024-08-01', 'Active');           

/*
Input: FullName, Email, City, LastPurchaseDate, Status
Output: FullName, Email

SELECT * là sai lầm vì nó sẽ đọc và hiển thị toàn bộ cột ra, không đúng với output được yêu cầu

đề bài có "Lấy danh sách Tên và Email của khách hàng ở Hà Nội, đã không mua hàng hơn 6 tháng (tính từ 01/04/2026 về trước) để gửi mail kích cầu".
trong where cần có 
City = 'Hà Nội'
Không mua hàng hơn 6 tháng tính từ 01/04/2026 nghĩa là trước ngày '2025-10-01'
cần email
không bị khoá
*/
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'and LastPurchaseDate < '2025-10-01'and Email is not null and Email <> '' and Status = 'Active';