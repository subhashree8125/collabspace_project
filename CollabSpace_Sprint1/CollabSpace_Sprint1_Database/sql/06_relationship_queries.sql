USE CollabSpaceDB;
GO

SELECT
    u.FirstName,
    u.LastName,
    d.Title
FROM dbo.[User] AS u
INNER JOIN dbo.Document AS d
ON u.UserID = d.OwnerID;
GO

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

SELECT
    d.Title,
    ds.SnapshotContent,
    ds.TakenAt
FROM dbo.DocumentSnapshot AS ds
INNER JOIN dbo.Document AS d
ON ds.DocumentID = d.DocumentID;
GO
