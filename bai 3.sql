-- 1. Tạo bảng cha trước (Đảm bảo CustomerID tồn tại để bảng con tham chiếu)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Tạo bảng con sau
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(19, 4) NOT NULL CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    CONSTRAINT fk_customer
        FOREIGN KEY (CustomerID) 
        REFERENCES CUSTOMERS(CustomerID)
);
