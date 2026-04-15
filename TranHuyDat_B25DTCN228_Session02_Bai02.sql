-- Vấn để của đoạn code đề bài là do chưa có NOT NULL trong các dữ liệu bắt buộc gây ra tình trạng rác email
-- Email cần bổ sung thêm UNIQUE để mỗi khác hàng là 1 email riêng biệt
-- Age không có check tuổi gây lỗi hệ thống
-- Đây là bài sau khi đã sửa lại
CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Age SMALLINT check(age > 0) default 18,
	Email VARCHAR(100) NOT NULL unique
);