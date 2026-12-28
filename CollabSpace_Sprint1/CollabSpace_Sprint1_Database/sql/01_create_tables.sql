USE CollabSpaceDB;
GO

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
