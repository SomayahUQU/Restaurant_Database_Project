CREATE SCHEMA IF NOT EXISTS Restaurant ;
USE Restaurant ;

CREATE TABLE Menu (
    MenuID       VARCHAR(4) NOT NULL  ,
    Item_Name    VARCHAR(50) NOT NULL,
    Price        DECIMAL NOT NULL  check (Price >0) ,
    Category     VARCHAR(20) NOT NULL CHECK (Category IN ('Appetizer', 'Main Course', 'Dessert')),
    Availability_Status VARCHAR(15) NOT NULL CHECK (Availability_Status IN ('Available', 'Unavailable')),
    constraint Menu_PK primary key(MenuID)
);

CREATE TABLE Customer(
  CustomerId     VARCHAR(4)  NOT NULL,
  Fname          VARCHAR(20) Not Null ,
  Lname          VARCHAR(20) Not Null ,
  Gender         VARCHAR(7)  CHECK(Gender IN ('Male','Female')),
  Phone_Number   varchar(15) UNIQUE  Not null ,
CONSTRAINT Customer_PK PRIMARY KEY (CustomerId) 
);

CREATE TABLE `Tables` (    
    TableID       VARCHAR(4) NOT NULL,
    NumberOfSeats INT CHECK (NumberOfSeats > 0),   
    Location      VARCHAR(50) CHECK(Location IN ('Window-side', 'Outdoor', 'center')),
    TableType     VARCHAR(20) CHECK(TableType IN ('round', 'square', 'rectangular')),    
    TableStatus   VARCHAR(20) NOT NULL CHECK(TableStatus IN ('Available', 'Reserved')),
     CONSTRAINT Tables_PK PRIMARY KEY (TableID)
);
    
CREATE TABLE Employees(
    EmployeeID   varchar(4) not NULL ,
    Fname        VARCHAR(50) NOT NULL,
    Lname        VARCHAR(50) NOT NULL,
    Gender       CHAR(6) NOT NULL CHECK (Gender IN ('Male', 'Female')),
    `Role`        VARCHAR(50) check (Role in ('Waiter', 'Manager', 'Chef', 'Cleaner')),
    Salary       DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    Phone_number VARCHAR(15) UNIQUE NOT NULL,
    CONSTRAINT Employee_PK PRIMARY KEY (EmployeeID)
);

CREATE TABLE`Order`( 
	OrderID        VARCHAR(4)  NOT NULL , 
	Order_Status   VARCHAR(100) CHECK( Order_Status IN ('Pending', 'Completed', 'Canceled') ) ,
	Order_date     DATETIME, 
    Payment_Method VARCHAR(100)  check ( Payment_Method IN  ('Cash', 'Credit Card')),
    CustomerID     VARCHAR(4), 
    TableID        VARCHAR(4), 
    EmployeeID     VARCHAR(4), 
    constraint Order_PK primary key(OrderID),
	constraint Order_FK1 FOREIGN KEY(CustomerID) references Customer(CustomerId) ON update cascade on delete cascade,
	constraint Order_FK2 FOREIGN KEY(TableID) references Tables(TableID) ON update cascade on delete cascade,
    constraint Order_FK3 FOREIGN KEY(EmployeeID) references Employees(EmployeeID) ON update cascade on delete cascade
); 

CREATE TABLE Reserved  (
CustomerID        VARCHAR(4),                          
TableID           VARCHAR(4),                            
Reservation_Start DATETIME,             
Reservation_End   DATETIME,                 
constraint Reserved_PK  PRIMARY KEY (CustomerID, TableID), 
constraint  Reserved_FK1 FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID) ON DELETE CASCADE,
constraint Reserved_FK2 FOREIGN KEY (TableID) REFERENCES Tables(TableID) ON DELETE CASCADE
);

CREATE TABLE `Contains` ( 
  MenuID     VARCHAR(4), 
  OrderID    VARCHAR(4), 
  constraint Contains_PK  PRIMARY KEY (MenuID, OrderID), 
  constraint  Contains_FK1 FOREIGN KEY (MenuID) REFERENCES Menu(MenuID) ON update cascade on delete cascade , 
  constraint Contains_FK2 FOREIGN KEY (OrderID) REFERENCES `Order` (OrderID) ON update cascade on delete cascade
);

CREATE TABLE  Customer_Allergies (
 CustomerId   VARCHAR(4)  ,
 Allergies    VARCHAR(20) ,
 constraint Customer_AllergiesPK primary key(CustomerId,Allergies),
 constraint Customer_AllergiesFK foreign key(CustomerId) references Customer(CustomerId) ON update cascade on delete cascade
);

INSERT INTO Menu (MenuID, Item_Name, Price, Category, Availability_Status) 
VALUES
('M001', 'Chicken Meal', 25.00, 'Main Course', 'Available'),
('M002', 'Shrimp Meal', 35.00, 'Main Course', 'Available'),
('M003', 'Fish Sandwich', 15.00, 'Main Course', 'Unavailable'),
('M004', 'French Fries', 8.00, 'Appetizer', 'Available'),
('M005', 'Vanilla Ice Cream', 5.00, 'Dessert', 'Available'
);


insert INTO Customer (CustomerId,Fname,Lname,Gender,Phone_Number)
VALUES ('C001','Ali','Alzahrani','Male',0591234567),
	   ('C002','Huda','Alharthi','Female',0589876543),
       ('C003','Saeed','Alghamdi','Male',0571237890),
	   ('C004','Layla','Alzahrani','Female',0594561230),
       ('C005','Youssef','Almutairi','Male',0567894561);
       
INSERT INTO `Tables` (TableID, NumberOfSeats, Location, TableType, TableStatus)
VALUES
('T001', 4, 'Outdoor', 'round', 'Reserved'),
('T002', 6, 'center', 'rectangular', 'Available'),
('T003', 2, 'Outdoor', 'square', 'Reserved'),
('T004', 8, 'Window-side','rectangular','Reserved' ),
('T005', 3, 'center', 'round', 'Available');

insert INTO Employees ( EmployeeID,Fname, Lname, Gender, Role, Salary, Phone_number)
VALUES
('E001','Ahmed', 'Ali', 'Male', 'Waiter', 5000, '0551234567'),
('E002','Sara', 'Khalid', 'Female', 'Chef', 7500, '0569876543'),
('E003','Omar', 'Hassan', 'Male', 'Manager', 10000, '0541237894'),
('E004','Saad', 'Mansour', 'Male', 'Waiter', 5000, '0534567890'),
('E005','Saleem', 'Saleh', 'Male', 'Cleaner', 2500, '0559871234');

INSERT INTO `Order` (OrderID, Order_Status, Order_date, Payment_Method,  CustomerID, TableID, EmployeeID)  
VALUES  
('O001', 'Completed', '2025-01-20 19:00', 'Credit Card', 'C001', 'T001', 'E001'), 
('O002', 'Pending', '2025-01-21 18:00', 'Cash', 'C002', 'T002', 'E002'), 
('O003', 'Completed', '2025-01-22 20:00', 'Credit Card', 'C003', 'T003', 'E003'), 
('O004', 'Completed', '2025-01-23 17:00', 'Cash', 'C004', 'T004', 'E004'), 
('O005', 'Completed', '2025-01-24 21:00', 'Cash','C005','T005','E005');

INSERT INTO Reserved (CustomerID, TableID, Reservation_Start, Reservation_End)  
VALUES  
('C001', 'T001', '2025-01-20 18:00', '2025-01-20 20:00'),
('C002', 'T003', '2025-01-21 17:30', '2025-01-21 19:30'),
('C003', 'T004', '2025-01-22 19:00', '2025-01-22 21:00'),
('C004', 'T002', '2025-01-23 16:00', '2025-01-23 18:00'),
('C005', 'T005', '2025-01-24 20:30', '2025-01-24 22:30');

INSERT INTO `Contains` (MenuID, OrderID)  
VALUES  
('M001', 'O001'), 
('M004', 'O001'), 
('M002', 'O002'), 
('M004', 'O003'), 
('M005', 'O004');

INSERT INTO  Customer_Allergies (CustomerId,Allergies)
VALUES 
('C001', 'Seafood'),('C002','Nuts'),
('C003','Dairy Products'),('C004','Gluten'),
('C005','Shellfish');

SELECT 
    o.OrderID,
    SUM(m.Price) AS TotalPrice
FROM 
    `ORDER` o
JOIN 
    `Contains` c ON o.OrderID = c.OrderID
JOIN 
    MENU m ON c.MenuID = m.MenuID
GROUP BY 
    o.OrderID;

UPDATE Employees
SET Salary = 9000
WHERE Fname = 'Sara' AND Lname = 'Khalid';

DELETE FROM Employees
WHERE Fname = 'Ahmed' AND Lname = 'Ali';

UPDATE `Tables`
SET TableStatus = 'Reserved'
WHERE TableID = 'T005';

update Customer 
SET Fname ='Ahmed'
where CustomerId= 'C001';

delete
from Customer_Allergies 
where CustomerId='C002';

SELECT TableID, NumberOfSeats, Location
FROM Tables;

SELECT Item_Name, Price 
FROM Menu
WHERE Availability_Status = 'Available';

SELECT TableStatus, COUNT(*) AS NumberOfTables
FROM Tables
GROUP BY TableStatus;

SELECT Category, COUNT(MenuID) AS NumberOfItems
FROM Menu
GROUP BY Category
HAVING COUNT(MenuID) > 1;


SELECT Item_Name, Price, Category
FROM Menu
ORDER BY Category;


SELECT 
    o.OrderID,
    c.Fname
FROM 
    `Order` o
INNER JOIN 
    Customer c ON o.CustomerID = c.CustomerId;

SELECT Fname, Lname
FROM Customer
WHERE CustomerId IN (
    SELECT CustomerId
    FROM `Order`
    WHERE Order_Status = 'Completed'
);
