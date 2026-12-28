USE CollabSpaceDB;
GO

CREATE INDEX IX_EditOperation_DocumentID_AppliedAt
ON dbo.EditOperation (DocumentID, AppliedAt);
GO
