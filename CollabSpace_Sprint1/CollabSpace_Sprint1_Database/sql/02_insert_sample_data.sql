USE CollabSpaceDB;
GO

INSERT INTO dbo.[User] (FirstName, LastName, Email)
VALUES
('Priya', 'Kumar', 'priya@gmail.com'),
('Rahul', 'Sharma', 'rahul@gmail.com'),
('Ananya', 'Ravi', 'ananya@gmail.com'),
('Arun', 'Kumar', 'arun@gmail.com'),
('Divya', 'Raj', 'divya@gmail.com'),
('Karthik', 'Mohan', 'karthik@gmail.com'),
('Sneha', 'Devi', 'sneha@gmail.com'),
('Vijay', 'Kumar', 'vijay@gmail.com'),
('Meena', 'Ravi', 'meena@gmail.com'),
('Sanjay', 'Raj', 'sanjay@gmail.com');
GO

INSERT INTO dbo.Document (OwnerID, Title)
VALUES
(1, 'Project Proposal'),
(2, 'Meeting Notes'),
(3, 'Research Paper'),
(4, 'Technical Report'),
(5, 'Business Plan'),
(6, 'Project Documentation'),
(7, 'Marketing Strategy'),
(8, 'Database Design'),
(9, 'User Manual'),
(10, 'Final Report');
GO

INSERT INTO dbo.[Session]
(DocumentID, UserID, ConnectedAt, LastSeenAt, Status)
VALUES
(1, 1, '2026-12-22 09:00:00', '2026-12-22 09:30:00', 'Active'),
(2, 2, '2026-12-22 09:10:00', '2026-12-22 09:40:00', 'Active'),
(3, 3, '2026-12-22 09:20:00', '2026-12-22 09:50:00', 'Active'),
(4, 4, '2026-12-22 09:30:00', '2026-12-22 10:00:00', 'Inactive'),
(5, 5, '2026-12-22 09:40:00', '2026-12-22 10:10:00', 'Active'),
(6, 6, '2026-12-22 09:50:00', '2026-12-22 10:20:00', 'Active'),
(7, 7, '2026-12-22 10:00:00', '2026-12-22 10:30:00', 'Inactive'),
(8, 8, '2026-12-22 10:10:00', '2026-12-22 10:40:00', 'Active'),
(9, 9, '2026-12-22 10:20:00', '2026-12-22 10:50:00', 'Active'),
(10, 10, '2026-12-22 10:30:00', '2026-12-22 11:00:00', 'Active');
GO

;WITH Numbers AS
(
    SELECT TOP (200)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS RowNum
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO dbo.EditOperation
(DocumentID, SessionID, OpType, PositionIndex, Content)
SELECT
    ((RowNum - 1) % 10) + 1,
    ((RowNum - 1) % 10) + 1,
    CASE
        WHEN RowNum % 2 = 0 THEN 'INSERT'
        ELSE 'DELETE'
    END,
    RowNum,
    CONCAT('Sample editing operation ', RowNum)
FROM Numbers;
GO

INSERT INTO dbo.DocumentSnapshot
(DocumentID, SnapshotContent)
VALUES
(1, 'Project Proposal Version 1'),
(2, 'Meeting Notes Version 1'),
(3, 'Research Paper Version 1'),
(4, 'Technical Report Version 1'),
(5, 'Business Plan Version 1'),
(6, 'Project Documentation Version 1'),
(7, 'Marketing Strategy Version 1'),
(8, 'Database Design Version 1'),
(9, 'User Manual Version 1'),
(10, 'Final Report Version 1');
GO
