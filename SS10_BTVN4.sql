CREATE DATABASE bai4_ss10;
USE bai4_ss10;

CREATE TABLE Pharmacy_Inventory (
Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
Drug_Name VARCHAR(255),
Batch_Number VARCHAR(50),
Expiry_Date DATE,
Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-01-01', 100),
('Paracetamol', 'B002', '2025-12-01', 200),
('Aspirin', 'B003', '2025-10-01', 150),
('Paracetamol Extra', 'B004', '2025-09-01', 80);

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN ANALYZE
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'para%'