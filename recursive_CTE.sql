CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT NULL
);

INSERT INTO Employees (EmployeeID, EmployeeName, ManagerID)
VALUES
(1, 'Rahul', NULL),
(2, 'Priya', 1),
(3, 'Arjun', 1),
(4, 'Sneha', 2),
(5, 'Kiran', 2),
(6, 'Amit', 4),
(7, 'Neha', 3),
(8, 'Vikram', 3),
(9, 'Pooja', 6),
(10, 'Ravi', 7);