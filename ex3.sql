/*
BÀI 3: THIẾT KẾ ĐƠN HÀNG - BẢNG ORDERS
1. Phân tích Đầu vào (Input / Logic Constraints)
- Primary Key: Mã đơn.
- Gắn biến thời gian: Default với Datetime thời điểm tạo (Current_timestamp).
- Constraint kiểm duyệt tổng tiền > 0.
- Foreign Key: Khóa ngoại liên kết chéo bảng Khách Hàng.

2. Bẫy dữ liệu (Tạo mã đơn mà không có bảng CUSTOMERS trước):
Khóa ngoại tham chiếu là quy tắc cứng. Bạn không thể "trỏ" một chiếc Order ảo về một mã Customers của bảng chưa hề có thật. Data engine sẽ ngắt thao tác báo Lỗi Khóa Ngoại.
>> Cách vượt bẫy (Best Practice): Thiết kế tạo bảng đơn mộc rỗng cấu trúc ràng buộc ngoài. Khi môi trường setup đầy đủ bảng Cha, cắm Ràng Buộc (Keys) vào sau bằng ALTER TABLE.

* THỰC THI SCRIPT HOÀN CHỈNH: *
*/

-- BƯỚC 1: Xây móng cấu trúc chung cho bảng Orders
CREATE TABLE ORDERS (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,         -- Mã Đơn
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,   -- Tự gán Date mặc định hôm nay nếu ko điền
    TotalAmount DECIMAL(18, 2) NOT NULL,
    CustomerID INT,
    
    CONSTRAINT CHK_TotalAmount CHECK (TotalAmount >= 0) -- Không một giỏ hàng nào được bán chịu hay âm tiền
);

-- BƯỚC 2: Móc Khóa Ngoại sau cùng (Script chạy trơn tru mượt mà ngay cả khi chạy thứ tự lộn xộn) 
ALTER TABLE ORDERS 
ADD CONSTRAINT FK_Orders_Customers 
FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID);
