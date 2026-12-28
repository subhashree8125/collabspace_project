USE CollabSpaceDB;
GO

DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
GO

SELECT 'User' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.[User]
UNION ALL
SELECT 'Document', COUNT(*) FROM dbo.Document
UNION ALL
SELECT 'Session', COUNT(*) FROM dbo.[Session]
UNION ALL
SELECT 'EditOperation', COUNT(*) FROM dbo.EditOperation
UNION ALL
SELECT 'DocumentSnapshot', COUNT(*) FROM dbo.DocumentSnapshot;
GO

SELECT * FROM dbo.[User];
SELECT * FROM dbo.Document;
SELECT * FROM dbo.[Session];
SELECT * FROM dbo.EditOperation;
SELECT * FROM dbo.DocumentSnapshot;
GO
