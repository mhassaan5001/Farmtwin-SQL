-- PART 1: DATABASE BANAO
CREATE DATABASE FarmTwin;
USE FarmTwin;

-- PART 2: TABLES BANAO (DDL)

CREATE TABLE Farmer (
  FarmerID INT PRIMARY KEY,
  Name VARCHAR(50) NOT NULL,
  Phone VARCHAR(15) UNIQUE,
  City VARCHAR(50) DEFAULT 'Peshawar'
);

CREATE TABLE Farm (
  FarmID INT PRIMARY KEY,
  FarmName VARCHAR(50) NOT NULL,
  Location VARCHAR(50),
  Size_Acres DECIMAL(5,2) CHECK (Size_Acres > 0),
  FarmerID INT,
  FOREIGN KEY (FarmerID) REFERENCES Farmer(FarmerID) ON DELETE CASCADE
);

CREATE TABLE Crop (
  CropID INT PRIMARY KEY,
  CropName VARCHAR(50) NOT NULL,
  Season VARCHAR(20) CHECK (Season IN ('Summer','Winter','All Season')),
  FarmID INT,
  FOREIGN KEY (FarmID) REFERENCES Farm(FarmID) ON DELETE CASCADE
);

CREATE TABLE Animal (
  AnimalID INT PRIMARY KEY,
  AnimalType VARCHAR(30) NOT NULL,
  Age INT CHECK (Age >= 0),
  FarmID INT,
  FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

CREATE TABLE Worker (
  WorkerID INT PRIMARY KEY,
  Name VARCHAR(50) NOT NULL,
  Salary INT CHECK (Salary > 0),
  FarmID INT,
  FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

CREATE TABLE Product (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(50) NOT NULL,
  Price INT CHECK (Price > 0),
  CropID INT,
  FOREIGN KEY (CropID) REFERENCES Crop(CropID)
);

CREATE TABLE Sale (
  SaleID INT PRIMARY KEY,
  ProductID INT,
  Quantity INT CHECK (Quantity > 0),
  SaleDate DATE,
  TotalAmount INT,
  FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

CREATE TABLE Expense (
  ExpenseID INT PRIMARY KEY,
  FarmID INT,
  ExpenseType VARCHAR(50),
  Amount INT CHECK (Amount > 0),
  ExpenseDate DATE,
  FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

-- PART 3: DATA DALO (DML - INSERT)

INSERT INTO Farmer VALUES (1,'Ali Khan','0300-1111111','Peshawar');
INSERT INTO Farmer VALUES (2,'Sara Bibi','0300-2222222','Mardan');
INSERT INTO Farmer VALUES (3,'Usman','0300-3333333','Charsadda');
INSERT INTO Farmer VALUES (4,'Ayesha','0300-4444444','Peshawar');
INSERT INTO Farmer VALUES (5,'Bilal','0300-5555555','Swabi');

INSERT INTO Farm VALUES (101,'Green Valley','Peshawar',10.5,1);
INSERT INTO Farm VALUES (102,'Sunny Farm','Mardan',8.0,2);
INSERT INTO Farm VALUES (103,'River Farm','Charsadda',12.0,3);
INSERT INTO Farm VALUES (104,'Hill Farm','Peshawar',5.5,4);
INSERT INTO Farm VALUES (105,'Fresh Farm','Swabi',7.5,5);

INSERT INTO Crop VALUES (201,'Wheat','Winter',101);
INSERT INTO Crop VALUES (202,'Rice','Summer',102);
INSERT INTO Crop VALUES (203,'Maize','Summer',103);
INSERT INTO Crop VALUES (204,'Sugarcane','All Season',101);
INSERT INTO Crop VALUES (205,'Vegetables','Winter',104);

INSERT INTO Animal VALUES (301,'Cow',4,101);
INSERT INTO Animal VALUES (302,'Buffalo',5,102);
INSERT INTO Animal VALUES (303,'Goat',2,101);
INSERT INTO Animal VALUES (304,'Cow',3,103);
INSERT INTO Animal VALUES (305,'Sheep',1,104);

INSERT INTO Worker VALUES (401,'Imran',25000,101);
INSERT INTO Worker VALUES (402,'Naveed',22000,102);
INSERT INTO Worker VALUES (403,'Kashif',28000,101);
INSERT INTO Worker VALUES (404,'Rehman',20000,103);
INSERT INTO Worker VALUES (405,'Zahid',26000,104);

INSERT INTO Product VALUES (501,'Wheat Bag',2000,201);
INSERT INTO Product VALUES (502,'Rice Bag',3500,202);
INSERT INTO Product VALUES (503,'Maize Bag',1800,203);
INSERT INTO Product VALUES (504,'Sugar',3000,204);
INSERT INTO Product VALUES (505,'Potato Bag',1500,205);

INSERT INTO Sale VALUES (601,501,10,'2026-12-01',20000);
INSERT INTO Sale VALUES (602,502,5,'2026-12-02',17500);
INSERT INTO Sale VALUES (603,501,8,'2026-12-03',16000);
INSERT INTO Sale VALUES (604,503,12,'2026-12-04',21600);
INSERT INTO Sale VALUES (605,504,6,'2026-12-05',18000);

INSERT INTO Expense VALUES (701,101,'Fertilizer',15000,'2026-11-20');
INSERT INTO Expense VALUES (702,102,'Seeds',8000,'2026-11-21');
INSERT INTO Expense VALUES (703,101,'Worker Salary',25000,'2026-12-01');
INSERT INTO Expense VALUES (704,103,'Medicine',5000,'2026-11-25');
INSERT INTO Expense VALUES (705,104,'Water',4000,'2026-11-28');

-- PART 4: UPDATE / DELETE EXAMPLE
UPDATE Worker SET Salary = 27000 WHERE WorkerID = 401;
DELETE FROM Expense WHERE ExpenseID = 705;

-- PART 5: 15 QUERIES (REPORT KE LIYE)
-- 1. Sab Farmer dikhao
SELECT * FROM Farmer;
-- 2. Peshawar ke Farmer
SELECT * FROM Farmer WHERE City = 'Peshawar';
-- 3. Salary ke hisab se Worker sort karo
SELECT * FROM Worker ORDER BY Salary DESC;
-- 4. Total Sale
SELECT SUM(TotalAmount) AS Total_Sale FROM Sale;
-- 5. Har Product ki total sale
SELECT ProductID, SUM(TotalAmount) AS Total FROM Sale GROUP BY ProductID;
-- 6. Jin Product ki sale 17000 se zyada hai
SELECT ProductID, SUM(TotalAmount) AS Total FROM Sale GROUP BY ProductID HAVING SUM(TotalAmount) > 17000;
-- 7. Farmer + Farm JOIN
SELECT Farmer.Name, Farm.FarmName FROM Farmer JOIN Farm ON Farmer.FarmerID = Farm.FarmerID;
-- 8. Farm + Crop JOIN
SELECT Farm.FarmName, Crop.CropName FROM Farm JOIN Crop ON Farm.FarmID = Crop.FarmID;
-- 9. Product + Sale JOIN
SELECT Product.ProductName, Sale.Quantity, Sale.TotalAmount FROM Product JOIN Sale ON Product.ProductID = Sale.ProductID;
-- 10. LEFT JOIN - Har Farm, Crop ho ya na ho
SELECT Farm.FarmName, Crop.CropName FROM Farm LEFT JOIN Crop ON Farm.FarmID = Crop.FarmID;
-- 11. Subquery - Sab se mehenga Product
SELECT * FROM Product WHERE Price = (SELECT MAX(Price) FROM Product);
-- 12. Subquery - Jin Farm par Expense 10000 se zyada hai
SELECT FarmName FROM Farm WHERE FarmID IN (SELECT FarmID FROM Expense WHERE Amount > 10000);
-- 13. UNION - Farmer aur Worker ke naam ek sath
SELECT Name FROM Farmer UNION SELECT Name FROM Worker;
-- 14. Har Farm ka total Expense
SELECT FarmID, SUM(Amount) AS Total_Expense FROM Expense GROUP BY FarmID;
-- 15. Report - Har Farmer ki total Sale
SELECT Farmer.Name, SUM(Sale.TotalAmount) AS Total_Sale FROM Farmer JOIN Farm ON Farmer.FarmerID = Farm.FarmerID JOIN Crop ON Farm.FarmID = Crop.FarmID JOIN Product ON Crop.CropID = Product.CropID JOIN Sale ON Product.ProductID = Sale.ProductID GROUP BY Farmer.Name;

-- PART 6: ADVANCED OBJECTS
CREATE VIEW Active_Farmers AS SELECT Name, City FROM Farmer WHERE City = 'Peshawar';
CREATE VIEW Farm_Sale_Report AS SELECT Farm.FarmName, SUM(Sale.TotalAmount) AS Total_Sale FROM Farm JOIN Crop ON Farm.FarmID = Crop.FarmID JOIN Product ON Crop.CropID = Product.CropID JOIN Sale ON Product.ProductID = Sale.ProductID GROUP BY Farm.FarmName;
CREATE INDEX idx_farmer_city ON Farmer(City);
CREATE INDEX idx_sale_date ON Sale(SaleDate);

DELIMITER //
CREATE PROCEDURE GetFarmerFarms(IN f_id INT)
BEGIN
  SELECT * FROM Farm WHERE FarmerID = f_id;
END //
DELIMITER ;

CREATE TABLE Stock (ProductID INT PRIMARY KEY, Quantity INT);
INSERT INTO Stock VALUES (501, 100);
DELIMITER //
CREATE TRIGGER Reduce_Stock AFTER INSERT ON Sale
FOR EACH ROW
BEGIN
  UPDATE Stock SET Quantity = Quantity - NEW.Quantity WHERE ProductID = NEW.ProductID;
END //
DELIMITER ;

-- TRANSACTION
START TRANSACTION;
INSERT INTO Sale VALUES (606, 502, 2, '2026-12-06', 7000);
ROLLBACK;
COMMIT;
