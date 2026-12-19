--Run this script in a practice database. It creates two small, independent datasets.
CREATE TABLE dbo.PracticeOrders (
 OrderID int PRIMARY KEY, CustomerID varchar(10), Region varchar(10),
 OrderDate date, Amount decimal(10,2), UpdatedAt datetime2(0)
);
INSERT INTO dbo.PracticeOrders VALUES
(1,'C101','East','2026-01-01',100,'2026-01-02T09:00:00'),
(2,'C101','East','2026-01-03',200,'2026-01-04T09:00:00'),
(3,'C102','West','2026-01-03',200,'2026-01-04T10:00:00'),
(4,'C101','East','2026-01-05',300,'2026-01-06T09:00:00'),
(5,'C102','West','2026-01-06',400,'2026-01-07T09:00:00'),
(6,'C103','East','2026-01-06',300,'2026-01-07T10:00:00'),
(7,'C102','West','2026-01-08',500,'2026-01-09T09:00:00'),
(8,'C103','East','2026-01-09',100,'2026-01-10T09:00:00');

CREATE TABLE dbo.CustomerUpdates (
 RecordID int PRIMARY KEY, CustomerID varchar(10), Email varchar(60),
 UpdatedAt datetime2(0)
);
INSERT INTO dbo.CustomerUpdates VALUES
(1,'C101','old101@example.com','2026-01-01T08:00:00'),
(2,'C101','new101@example.com','2026-01-05T08:00:00'),
(3,'C102','old102@example.com','2026-01-02T08:00:00'),
(4,'C102','new102@example.com','2026-01-08T08:00:00'),
(5,'C103','only103@example.com','2026-01-04T08:00:00');
