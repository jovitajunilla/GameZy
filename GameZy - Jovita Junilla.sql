-- CREATE TABLE GmBuyer
CREATE TABLE GmBuyer (
    BuyerID CHAR(5) CONSTRAINT chk_BuyerID CHECK (REGEXP_LIKE(BuyerID, '^BU[0-9]{3}$')) PRIMARY KEY,
    BuyerName VARCHAR2(50) NOT NULL,
    BuyerGender VARCHAR2(10) NOT NULL,
    BuyerAddress VARCHAR2(50) NOT NULL,
    BuyerEmail VARCHAR2(50) NOT NULL,
    BuyerDOB DATE NOT NULL
);

-- CREATE TABLE GmSeller
CREATE TABLE GmSeller (
    SellerID CHAR(5) CONSTRAINT chk_SellerID CHECK (REGEXP_LIKE(SellerID, '^SE[0-9]{3}$')) PRIMARY KEY,
    SellerName VARCHAR2(50) NOT NULL,
    SellerGender VARCHAR2(10) NOT NULL,
    SellerAddress VARCHAR2(50) NOT NULL
);

-- CREATE TABLE GmAccessoriesType
CREATE TABLE GmAccessoriesType (
    AccessoriesTypeID CHAR(5) CONSTRAINT chk_AccessoriesTypeID CHECK (REGEXP_LIKE(AccessoriesTypeID, '^AT[0-9]{3}$')) PRIMARY KEY,
    AccessoriesTypeName VARCHAR2(50) NOT NULL
);

-- CREATE TABLE GmAccessories
CREATE TABLE GmAccessories (
    AccessoriesID CHAR(5) CONSTRAINT chk_AccessoriesID CHECK (REGEXP_LIKE(AccessoriesID, '^AC[0-9]{3}$')) PRIMARY KEY,
    AccessoriesTypeID CHAR(5) REFERENCES GmAccessoriesType(AccessoriesTypeID) 
        ON DELETE CASCADE NOT NULL,
    AccessoriesName VARCHAR2(50) NOT NULL,
    AccessoriesPrice INT NOT NULL
);

-- CREATE TABLE TransactionHeader
CREATE TABLE TransactionHeader (
    TransactionID CHAR(5) CONSTRAINT chk_TransactionID CHECK (REGEXP_LIKE(TransactionID, '^TR[0-9]{3}$')) PRIMARY KEY,
    SellerID CHAR(5) REFERENCES GmSeller(SellerID) 
        ON DELETE CASCADE not null,
    BuyerID CHAR(5) REFERENCES GmBuyer(BuyerID) 
        ON DELETE CASCADE not null,
    TransactionDate DATE NOT NULL
);

-- CREATE TABLE TransactionDetail
CREATE TABLE TransactionDetail (
    TransactionID CHAR(5) REFERENCES TransactionHeader(TransactionID) 
        ON DELETE CASCADE NOT NULL,
    AccessoriesID CHAR(5) REFERENCES GmAccessories(AccessoriesID) 
        ON DELETE CASCADE NOT NULL,
    Quantity INT NOT NULL,
    CONSTRAINT pk_TransactionDetail PRIMARY KEY (TransactionID, AccessoriesID)
);

INSERT INTO GmBuyer VALUES 
('BU001', 'John Doe', 'Male', '123 Maple Street', 'john.doe@example.com', TO_DATE('1990-05-15', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU002', 'Jane Smith', 'Female', '456 Oak Avenue', 'jane.smith@example.com', TO_DATE('1992-03-22', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU003', 'Alice Brown', 'Female', '654 Elm Street', 'alice.brown@example.com', TO_DATE('1985-12-05', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU004', 'David Wilson', 'Male', '987 Cedar Road', 'david.wilson@example.com', TO_DATE('1988-07-11', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU006', 'Michael Taylor', 'Male', '111 Palm Street', 'michael.taylor@example.com', TO_DATE('1980-03-09', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU007', 'Emily Adams', 'Female', '222 Ash Lane', 'emily.adams@example.com', TO_DATE('1995-06-17', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU008', 'Daniel White', 'Male', '333 Hickory Drive', 'daniel.white@example.com', TO_DATE('1989-10-25', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU009', 'Sophia Harris', 'Female', '444 Aspen Road', 'sophia.harris@example.com', TO_DATE('1994-12-02', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU011', 'Olivia Parker', 'Female', '777 Birch Lane', 'olivia.parker@example.com', TO_DATE('1987-11-13', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU012', 'Ethan Evans', 'Male', '123 Cypress Street', 'ethan.evans@example.com', TO_DATE('1990-02-18', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU013', 'Charlotte Rivera', 'Female', '891 Aspen Heights', 'charlotte.rivera@example.com', TO_DATE('1986-08-28', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU014', 'Liam Lewis', 'Male', '456 Palm Grove', 'liam.lewis@example.com', TO_DATE('1983-01-30', 'YYYY-MM-DD'));
INSERT INTO GmBuyer VALUES 
('BU015', 'Emma Sanchez', 'Female', '258 Rose Boulevard', 'emma.sanchez@example.com', TO_DATE('1997-05-21', 'YYYY-MM-DD'));



INSERT INTO GmSeller VALUES ('SE001', 'Mark Johnson', 'Male', '789 Pine Road');
INSERT INTO GmSeller VALUES ('SE002', 'Emily Davis', 'Female', '321 Birch Lane');
INSERT INTO GmSeller VALUES ('SE003', 'Samuel Martinez', 'Male', '123 Cherry Lane');
INSERT INTO GmSeller VALUES ('SE004', 'Olivia Lee', 'Female', '987 Fir Street');
INSERT INTO GmSeller VALUES ('SE006', 'Isabella Walker', 'Female', '666 Sycamore Boulevard');
INSERT INTO GmSeller VALUES ('SE007', 'Joshua Young', 'Male', '777 Maple Drive');
INSERT INTO GmSeller VALUES ('SE008', 'Amelia Carter', 'Female', '888 Pinewood Court');
INSERT INTO GmSeller  VALUES ('SE009', 'Christopher Scott', 'Male', '999 Evergreen Terrace');
INSERT INTO GmSeller  VALUES ('SE011', 'Jack Edwards', 'Male', '333 Hazelwood Court');
INSERT INTO GmSeller  VALUES ('SE012', 'Victoria Torres', 'Female', '901 Cherry Drive');
INSERT INTO GmSeller  VALUES ('SE013', 'Benjamin Ward', 'Male', '789 Sunset Avenue');
INSERT INTO GmSeller  VALUES ('SE014', 'Sophia Brooks', 'Female', '456 Sunrise Parkway');
INSERT INTO GmSeller  VALUES ('SE015', 'Henry Turner', 'Male', '654 Lakeview Road');



INSERT INTO GmAccessoriesType  VALUES ('AT001', 'Acel');
INSERT INTO GmAccessoriesType  VALUES ('AT002', 'Lenopo');
INSERT INTO GmAccessoriesType  VALUES ('AT003', 'Razel');
INSERT INTO GmAccessoriesType  VALUES ('AT004', 'Razel');
INSERT INTO GmAccessoriesType  VALUES ('AT005', 'Xbok');
INSERT INTO GmAccessoriesType  VALUES ('AT007', 'Logitek');
INSERT INTO GmAccessoriesType  VALUES ('AT008', 'Razel');
INSERT INTO GmAccessoriesType  VALUES ('AT009', 'Logitek');
INSERT INTO GmAccessoriesType  VALUES ('AT010', 'Acel');
INSERT INTO GmAccessoriesType  VALUES ('AT012', 'Lenopo');
INSERT INTO GmAccessoriesType  VALUES ('AT013', 'Lenopo');
INSERT INTO GmAccessoriesType  VALUES ('AT014', 'Xbok');
INSERT INTO GmAccessoriesType  VALUES ('AT015', 'Logitek');
INSERT INTO GmAccessoriesType  VALUES ('AT016', 'Razel');


INSERT INTO GmAccessories   VALUES ('AC001', 'AT001', 'Gaming Headset', 50000);

INSERT INTO GmAccessories   VALUES ('AC002', 'AT002', 'Gaming Keyboard', 20000);

INSERT INTO GmAccessories   VALUES ('AC003', 'AT003', 'Gaming Mouse', 150000);

INSERT INTO GmAccessories   VALUES ('AC004', 'AT001', 'Gaming Earphone', 3000000);

INSERT INTO GmAccessories   VALUES ('AC005', 'AT002', 'Gaming Headset V2', 120000);

INSERT INTO GmAccessories   VALUES ('AC006', 'AT003', 'Keyboard x Alien', 800000);

INSERT INTO GmAccessories   VALUES ('AC007', 'AT004', 'Alienware', 50000);

INSERT INTO GmAccessories   VALUES ('AC008', 'AT005', 'Gaming Keyboard x Alien', 70000);

INSERT INTO GmAccessories   VALUES ('AC010', 'AT007', 'Gaming Chair', 120000);

INSERT INTO GmAccessories   VALUES ('AC011', 'AT008', 'Gaming', 450000);

INSERT INTO GmAccessories   VALUES ('AC012', 'AT009', 'Notebook Gaming', 50000);

INSERT INTO GmAccessories   VALUES ('AC013', 'AT010', 'Gaming Desk', 80000);

INSERT INTO GmAccessories   VALUES ('AC014', 'AT012', 'Gaming Set', 300000);

INSERT INTO GmAccessories   VALUES ('AC015', 'AT007', 'Console Controller', 250000);

INSERT INTO GmAccessories   VALUES ('AC016', 'AT008', 'VR Headset', 150000);

INSERT INTO GmAccessories   VALUES ('AC017', 'AT009', 'Desk Alienware', 70000);

INSERT INTO GmAccessories   VALUES ('AC018', 'AT010', 'RGB Light', 90000);

INSERT INTO GmAccessories   VALUES ('AC020', 'AT012', 'RGB Light', 200000);

INSERT INTO GmAccessories   VALUES ('AC021', 'AT013', 'Mouse Pad', 50000);

INSERT INTO GmAccessories   VALUES ('AC022', 'AT014', 'Mouse Light', 75000);

INSERT INTO GmAccessories   VALUES ('AC023', 'AT015', 'Office Chair Alienware', 900000);

INSERT INTO GmAccessories   VALUES ('AC024', 'AT016', 'Keyboard RGB', 1200000);

INSERT INTO GmAccessories   VALUES ('AC025', 'AT012', 'Alienware Keyboard', 75000);

INSERT INTO GmAccessories   VALUES ('AC026', 'AT013', 'Headset Gaming V2', 300000);

INSERT INTO GmAccessories   VALUES ('AC027', 'AT014', 'Headphones Set', 50000);

INSERT INTO GmAccessories   VALUES ('AC028', 'AT015', 'Mouse Pad RGB', 600000);

INSERT INTO GmAccessories   VALUES ('AC029', 'AT016', 'Gaming Mouse v2', 1500000);



INSERT INTO TransactionHeader   VALUES ('TR001', 'SE001', 'BU001', TO_DATE('2025-01-01', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR002', 'SE002', 'BU002', TO_DATE('2025-01-02', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR003', 'SE003', 'BU003', TO_DATE('2025-01-03', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR004', 'SE004', 'BU004', TO_DATE('2025-01-04', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR006', 'SE006', 'BU006', TO_DATE('2025-01-06', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR007', 'SE007', 'BU007', TO_DATE('2025-01-07', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR008', 'SE008', 'BU008', TO_DATE('2025-01-08', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR009', 'SE009', 'BU009', TO_DATE('2025-01-09', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR011', 'SE011', 'BU011', TO_DATE('2025-01-11', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR012', 'SE012', 'BU012', TO_DATE('2025-01-12', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR013', 'SE013', 'BU013', TO_DATE('2025-01-13', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR014', 'SE014', 'BU014', TO_DATE('2025-01-14', 'YYYY-MM-DD'));
INSERT INTO TransactionHeader   VALUES ('TR015', 'SE015', 'BU015', TO_DATE('2025-01-15', 'YYYY-MM-DD'));



INSERT INTO TransactionDetail   VALUES ('TR001', 'AC001', 2);
INSERT INTO TransactionDetail   VALUES ('TR001', 'AC002', 1);
INSERT INTO TransactionDetail   VALUES ('TR002', 'AC003', 3);
INSERT INTO TransactionDetail   VALUES ('TR003', 'AC004', 1);
INSERT INTO TransactionDetail   VALUES ('TR003', 'AC005', 2);
INSERT INTO TransactionDetail   VALUES ('TR004', 'AC006', 1);
INSERT INTO TransactionDetail   VALUES ('TR004', 'AC007', 4);
INSERT INTO TransactionDetail   VALUES ('TR006', 'AC008', 3);
INSERT INTO TransactionDetail   VALUES ('TR006', 'AC010', 2);
INSERT INTO TransactionDetail   VALUES ('TR006', 'AC011', 1);
INSERT INTO TransactionDetail   VALUES ('TR007', 'AC012', 5);
INSERT INTO TransactionDetail   VALUES ('TR007', 'AC013', 3);
INSERT INTO TransactionDetail   VALUES ('TR008', 'AC014', 2);
INSERT INTO TransactionDetail   VALUES ('TR008', 'AC015', 1);
INSERT INTO TransactionDetail   VALUES ('TR009', 'AC016', 3);
INSERT INTO TransactionDetail   VALUES ('TR009', 'AC017', 4);
INSERT INTO TransactionDetail   VALUES ('TR011', 'AC018', 2);
INSERT INTO TransactionDetail   VALUES ('TR011', 'AC020', 1);
INSERT INTO TransactionDetail   VALUES ('TR011', 'AC021', 2);
INSERT INTO TransactionDetail   VALUES ('TR012', 'AC022', 1);
INSERT INTO TransactionDetail   VALUES ('TR012', 'AC023', 1);
INSERT INTO TransactionDetail   VALUES ('TR013', 'AC024', 1);
INSERT INTO TransactionDetail   VALUES ('TR013', 'AC025', 3);
INSERT INTO TransactionDetail   VALUES ('TR014', 'AC026', 2);
INSERT INTO TransactionDetail   VALUES ('TR014', 'AC027', 4);
INSERT INTO TransactionDetail   VALUES ('TR015', 'AC028', 1);
INSERT INTO TransactionDetail   VALUES ('TR015', 'AC029', 1);


--1
SELECT * FROM GmBuyer

--2
ALTER TABLE GmAccessories
ADD CONSTRAINT GmAccessories_Price_CK CHECK (AccessoriesPrice>=0)

--3
ALTER TABLE GmBuyer
ADD CONSTRAINT GmBuyer_Email_CK CHECK (BuyerEmail LIKE '%.com')

--4
GRANT SELECT, INSERT ON GmBuyer TO User1
SELECT * FROM USER_TAB_PRIVS

--5
UPDATE GmAccessories
SET AccessoriesPrice = AccessoriesPrice*1.1 WHERE AccessoriesTypeID LIKE 'AT001' AND AccessoriesPrice<=500000

--6
SELECT AccessoriesName, AccessoriesPrice FROM GmAccessories 
WHERE AccessoriesPrice>=300000
ORDER BY AccessoriesPrice DESC

--7
SELECT BuyerID, SUBSTR(BuyerName,1,3) FirstThreeChars ,BuyerEmail, REPLACE(BuyerEmail,'a','@')||' '||BuyerEmail FROM GmBuyer
ORDER BY BuyerName ASC

--8
SELECT BuyerName, AccessoriesName, TransactionDate, SUM(td.Quantity*AccessoriesPrice) AS TotalPrice FROM TransactionHeader th
INNER JOIN TransactionDetail td ON th.TransactionID = td.TransactionID
INNER JOIN GmAccessories ac ON ac.AccessoriesID = td.AccessoriesID
INNER JOIN GmBuyer buy ON buy.BuyerID = th.BuyerID
GROUP BY BuyerName, AccessoriesName, TransactionDate
ORDER BY TransactionDate ASC

--9
SELECT AccessoriesTypeName, SUM(td.Quantity*AccessoriesPrice) TotalSalesAmount, 
AVG(td.Quantity * AccessoriesPrice) AverageAccessoriesPrice FROM TransactionDetail td
JOIN GmAccessories ac ON ac.AccessoriesID = td.AccessoriesID
JOIN GmAccessoriesType atp ON atp.AccessoriesTypeID = ac.AccessoriesTypeID
GROUP BY AccessoriesTypeName
HAVING SUM(td.Quantity*AccessoriesPrice) >= 100000
ORDER BY TotalSalesAmount DESC

--10
SELECT AccessoriesName, AccessoriesPrice, SUM(td.Quantity) Quantity, SUM(td.Quantity*AccessoriesPrice) TotalSales FROM GmAccessories ac
INNER JOIN TransactionDetail td ON td.AccessoriesID = ac.AccessoriesID
GROUP BY AccessoriesName, AccessoriesPrice
HAVING SUM(td.Quantity*AccessoriesPrice) > (
    SELECT AVG(Quantity*AccessoriesPrice) FROM TransactionDetail td
    JOIN GmAccessories ac ON ac.AccessoriesID = td.AccessoriesID
)
ORDER BY AccessoriesName ASC
