CREATE DATABASE ss10_ex04;
USE ss10_ex04;

-- Tạo bảng
CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT PRIMARY KEY AUTO_INCREMENT,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE, 
    Quantity INT
);

-- Hai Index đơn lẻ 
CREATE INDEX idx_drugname ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expirydate ON Pharmacy_Inventory(Expiry_Date);

/* MySQL chọn 1 Index, cột còn lại lọc thủ công -> hiệu năng chưa tối ưu */

-- Composite Index
CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);
/* MySQL dùng cả 2 cột trong cùng Index -> hiệu năng tốt hơn */

EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date < '2026-12-31';
 