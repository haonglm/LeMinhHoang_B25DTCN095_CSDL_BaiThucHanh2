CREATE DATABASE EMPLOY_MANAGEMENT;
USE EMPLOY_MANAGEMENT;

CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName NVARCHAR(100),
    Salary DECIMAL(10, 2),
    DeptId INT,
    Phone VARCHAR(15)
);

INSERT INTO Employees (EmpId, EmpName, Salary, DeptId, Phone)
VALUES 
(101, N'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, N'Trần Văn Hùng', 400, 2, '0912223344'),
(103, N'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, N'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, N'Phạm Trà My', 600, 2, '0945556677');

SELECT * FROM Employees
WHERE Salary > 800;

SELECT * FROM Employees
WHERE Salary BETWEEN 500 AND 1500;

SELECT * FROM Employees
WHERE DeptId IN(1,3);

SELECT * FROM Employees
WHERE EmpName LIKE N'Nguyễn%';

SELECT EmpId, EmpName, Salary,
	CASE 
		WHEN Salary < 500 THEN 'Thực tập'
        WHEN Salary < 1000 THEN 'Nhân viên'
        WHEN Salary < 2000 THEN 'Trưởng nhóm'
        ELSE 'Quản lý'
	END AS SalaryLevel
FROM Employees;
