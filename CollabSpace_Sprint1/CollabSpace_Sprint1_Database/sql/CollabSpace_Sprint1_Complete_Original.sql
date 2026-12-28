/*
COLLABSPACE - SPRINT 1 COMPLETE SQL SCRIPT
Parts 1 to 8
Platform: Microsoft SQL Server / SSMS

WARNING:
This is the complete script used for Sprint 1.
The existing CollabSpaceDB has already been created, populated, and tested.
Do NOT execute this script again against the existing populated database.
It contains CREATE TABLE and INSERT statements and will cause errors/duplicate data.

Run only when intentionally building a fresh, empty CollabSpaceDB.
*/

-- PART 1: SELECT DATABASE AND CREATE FIVE TABLES

USE CollabSpaceDB;
GO

-- 1. USER TABLE
CREATE TABLE dbo.[User]
(
    UserID INT IDENTITY(1,1)
        CONSTRAINT PK_User PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_User_Email UNIQUE
);
GO

-- 2. DOCUMENT TABLE
CREATE TABLE dbo.Document
(
    DocumentID INT IDENTITY(1,1)
        CONSTRAINT PK_Document PRIMARY KEY,
    OwnerID INT NOT NULL,
    Title NVARCHAR(200) NOT NULL,
    CreatedAt DATETIME2(6) NOT NULL
        CONSTRAINT DF_Document_CreatedAt DEFAULT SYSDATETIME(),
    CONSTRAINT FK_Document_User
        FOREIGN KEY (OwnerID)
        REFERENCES dbo.[User](UserID)
);
GO

-- 3. SESSION TABLE
CREATE TABLE dbo.[Session]
(
    SessionID INT IDENTITY(1,1)
        CONSTRAINT PK_Session PRIMARY KEY,
    DocumentID INT NOT NULL,
    UserID INT NOT NULL,
    ConnectedAt DATETIME2(6) NOT NULL,
    LastSeenAt DATETIME2(6) NOT NULL,
    Status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Session_Status DEFAULT 'Active',
    CONSTRAINT FK_Session_Document
        FOREIGN KEY (DocumentID)
        REFERENCES dbo.Document(DocumentID),
    CONSTRAINT FK_Session_User
        FOREIGN KEY (UserID)
        REFERENCES dbo.[User](UserID),
    CONSTRAINT CK_Session_Status
        CHECK (Status IN ('Active', 'Inactive')),
    CONSTRAINT CK_Session_Timestamps
        CHECK (LastSeenAt >= ConnectedAt)
);
GO

-- 4. EDIT OPERATION TABLE
CREATE TABLE dbo.EditOperation
(
    OperationID BIGINT IDENTITY(1,1)
        CONSTRAINT PK_EditOperation PRIMARY KEY,
    DocumentID INT NOT NULL,
    SessionID INT NOT NULL,
    OpType NVARCHAR(10) NOT NULL,
    PositionIndex INT NOT NULL,
    Content NVARCHAR(MAX) NOT NULL,
    AppliedAt DATETIME2(6) NOT NULL
        CONSTRAINT DF_EditOperation_AppliedAt DEFAULT SYSDATETIME(),
    CONSTRAINT FK_EditOperation_Document
        FOREIGN KEY (DocumentID)
        REFERENCES dbo.Document(DocumentID),
    CONSTRAINT FK_EditOperation_Session
        FOREIGN KEY (SessionID)
        REFERENCES dbo.[Session](SessionID),
    CONSTRAINT CK_EditOperation_OpType
        CHECK (OpType IN ('INSERT', 'DELETE')),
    CONSTRAINT CK_EditOperation_Position
        CHECK (PositionIndex >= 0)
);
GO

-- 5. DOCUMENT SNAPSHOT TABLE
CREATE TABLE dbo.DocumentSnapshot
(
    SnapshotID INT IDENTITY(1,1)
        CONSTRAINT PK_DocumentSnapshot PRIMARY KEY,
    DocumentID INT NOT NULL,
    SnapshotContent NVARCHAR(MAX) NOT NULL,
    TakenAt DATETIME2(6) NOT NULL
        CONSTRAINT DF_DocumentSnapshot_TakenAt DEFAULT SYSDATETIME(),
    CONSTRAINT FK_DocumentSnapshot_Document
        FOREIGN KEY (DocumentID)
        REFERENCES dbo.Document(DocumentID)
);
GO


-- PART 2: INSERT SAMPLE RECORDS

-- USER: 10 RECORDS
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

-- DOCUMENT: 10 RECORDS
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

-- SESSION: 10 RECORDS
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

-- EDIT OPERATION: 200 RECORDS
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

-- DOCUMENT SNAPSHOT: 10 RECORDS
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


-- PART 3: CREATE REQUIRED INDEX

CREATE INDEX IX_EditOperation_DocumentID_AppliedAt
ON dbo.EditOperation (DocumentID, AppliedAt);
GO


-- PART 4: VERIFY ALL FIVE TABLES AND RECORD COUNTS

SELECT 'User' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.[User]
UNION ALL
SELECT 'Document', COUNT(*)
FROM dbo.Document
UNION ALL
SELECT 'Session', COUNT(*)
FROM dbo.[Session]
UNION ALL
SELECT 'EditOperation', COUNT(*)
FROM dbo.EditOperation
UNION ALL
SELECT 'DocumentSnapshot', COUNT(*)
FROM dbo.DocumentSnapshot;
GO


-- PART 5: VERIFY PRIMARY KEYS, FOREIGN KEYS AND CONSTRAINTS

-- Display all table constraints
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;
GO

-- Display foreign key relationships
SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable
FROM sys.foreign_keys AS fk;
GO

-- Verify index
SELECT
    name AS IndexName,
    OBJECT_NAME(object_id) AS TableName
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.EditOperation')
AND name = 'IX_EditOperation_DocumentID_AppliedAt';
GO


-- PART 6: TEST DATABASE CONSTRAINTS

-- TEST 1: UNIQUE EMAIL CONSTRAINT
BEGIN TRY
    INSERT INTO dbo.[User] (FirstName, LastName, Email)
    VALUES ('Test', 'User', 'priya@gmail.com');

    PRINT 'UNIQUE TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'UNIQUE TEST PASSED';
END CATCH;
GO

-- TEST 2: CHECK OpType CONSTRAINT
BEGIN TRY
    INSERT INTO dbo.EditOperation
    (DocumentID, SessionID, OpType, PositionIndex, Content)
    VALUES
    (1, 1, 'UPDATE', 10, 'Invalid operation');

    PRINT 'OPTYPE TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'OPTYPE TEST PASSED';
END CATCH;
GO

-- TEST 3: CHECK PositionIndex CONSTRAINT
BEGIN TRY
    INSERT INTO dbo.EditOperation
    (DocumentID, SessionID, OpType, PositionIndex, Content)
    VALUES
    (1, 1, 'INSERT', -5, 'Invalid position');

    PRINT 'POSITION TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'POSITION TEST PASSED';
END CATCH;
GO

-- TEST 4: FOREIGN KEY CONSTRAINT
BEGIN TRY
    INSERT INTO dbo.Document (OwnerID, Title)
    VALUES (999, 'Invalid Document');

    PRINT 'FOREIGN KEY TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'FOREIGN KEY TEST PASSED';
END CATCH;
GO

-- TEST 5: DEFAULT STATUS CONSTRAINT
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.[Session]
    (DocumentID, UserID, ConnectedAt, LastSeenAt)
    VALUES
    (1, 1, SYSDATETIME(), SYSDATETIME());

    IF EXISTS
    (
        SELECT 1
        FROM dbo.[Session]
        WHERE SessionID = SCOPE_IDENTITY()
        AND Status = 'Active'
    )
        PRINT 'DEFAULT TEST PASSED';
    ELSE
        PRINT 'DEFAULT TEST FAILED';

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'DEFAULT TEST FAILED';
END CATCH;
GO


-- PART 7: VERIFY TABLE RELATIONSHIPS USING JOIN

-- USER AND DOCUMENT
SELECT
    u.FirstName,
    u.LastName,
    d.Title
FROM dbo.[User] AS u
INNER JOIN dbo.Document AS d
ON u.UserID = d.OwnerID;
GO

-- DOCUMENT AND SESSION
SELECT
    d.Title,
    u.FirstName,
    s.Status
FROM dbo.[Session] AS s
INNER JOIN dbo.Document AS d
ON s.DocumentID = d.DocumentID
INNER JOIN dbo.[User] AS u
ON s.UserID = u.UserID;
GO

-- EDIT OPERATION DETAILS
SELECT
    e.OperationID,
    d.Title,
    s.SessionID,
    e.OpType,
    e.PositionIndex,
    e.AppliedAt
FROM dbo.EditOperation AS e
INNER JOIN dbo.Document AS d
ON e.DocumentID = d.DocumentID
INNER JOIN dbo.[Session] AS s
ON e.SessionID = s.SessionID;
GO

-- DOCUMENT SNAPSHOTS
SELECT
    d.Title,
    ds.SnapshotContent,
    ds.TakenAt
FROM dbo.DocumentSnapshot AS ds
INNER JOIN dbo.Document AS d
ON ds.DocumentID = d.DocumentID;
GO


-- PART 8: FINAL DATABASE VERIFICATION

-- Check all database constraints
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
GO

-- Final table record counts
SELECT 'User' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.[User]
UNION ALL
SELECT 'Document', COUNT(*)
FROM dbo.Document
UNION ALL
SELECT 'Session', COUNT(*)
FROM dbo.[Session]
UNION ALL
SELECT 'EditOperation', COUNT(*)
FROM dbo.EditOperation
UNION ALL
SELECT 'DocumentSnapshot', COUNT(*)
FROM dbo.DocumentSnapshot;
GO

-- Display all five tables
SELECT * FROM dbo.[User];
SELECT * FROM dbo.Document;
SELECT * FROM dbo.[Session];
SELECT * FROM dbo.EditOperation;
SELECT * FROM dbo.DocumentSnapshot;
GO
