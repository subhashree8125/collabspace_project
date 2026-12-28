USE CollabSpaceDB;
GO

BEGIN TRY
    INSERT INTO dbo.[User] (FirstName, LastName, Email)
    VALUES ('Test', 'User', 'priya@gmail.com');

    PRINT 'UNIQUE TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'UNIQUE TEST PASSED';
END CATCH;
GO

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

BEGIN TRY
    INSERT INTO dbo.Document (OwnerID, Title)
    VALUES (999, 'Invalid Document');

    PRINT 'FOREIGN KEY TEST FAILED';
END TRY
BEGIN CATCH
    PRINT 'FOREIGN KEY TEST PASSED';
END CATCH;
GO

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
