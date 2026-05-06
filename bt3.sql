CREATE DATABASE Session10_3;
USE Session10_3;
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Departments VALUES
(1, 'Khoa Noi'), (2, 'Khoa Ngoai');

INSERT INTO Patients VALUES
(1, 'Nguyen Van A', 1),
(2, 'Tran Thi B', 1),
(3, 'Le Van C', 2);

INSERT INTO Invoices VALUES
(1, 1, 500000),
(2, 2, 700000),
(3, 3, 1000000);


CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Patients p ON d.Dept_ID = p.Dept_ID
JOIN Invoices i ON p.Patient_ID = i.Patient_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

