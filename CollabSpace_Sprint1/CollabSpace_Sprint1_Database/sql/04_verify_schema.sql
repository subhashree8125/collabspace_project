USE CollabSpaceDB;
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

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;
GO

SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable
FROM sys.foreign_keys AS fk;
GO

SELECT
    name AS IndexName,
    OBJECT_NAME(object_id) AS TableName
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.EditOperation')
AND name = 'IX_EditOperation_DocumentID_AppliedAt';
GO
