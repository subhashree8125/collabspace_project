# CollabSpace – Sprint 1 Data Schema

## 1. Project overview
Database: `CollabSpaceDB`  
Platform: Microsoft SQL Server  
Purpose: Store users, documents, collaboration sessions, editing operations, and document snapshots.

## 2. Entities and attributes

| Entity | Attributes |
|---|---|
| User | UserID, FirstName, LastName, Email |
| Document | DocumentID, OwnerID, Title, CreatedAt |
| Session | SessionID, DocumentID, UserID, ConnectedAt, LastSeenAt, Status |
| EditOperation | OperationID, DocumentID, SessionID, OpType, PositionIndex, Content, AppliedAt |
| DocumentSnapshot | SnapshotID, DocumentID, SnapshotContent, TakenAt |

## 3. Relationships

| Relationship | Type | Implementation |
|---|---|---|
| User – Document | One-to-Many | `Document.OwnerID` references `User.UserID`. A user can own multiple documents. |
| Document – Session | One-to-Many | `Session.DocumentID` references `Document.DocumentID`. A document can have multiple sessions. |
| User – Session | One-to-Many | `Session.UserID` references `User.UserID`. A user can participate in multiple sessions. |
| Document – EditOperation | One-to-Many | `EditOperation.DocumentID` references `Document.DocumentID`. A document can have multiple edit operations. |
| Session – EditOperation | One-to-Many | `EditOperation.SessionID` references `Session.SessionID`. A session can produce multiple edit operations. |
| Document – DocumentSnapshot | One-to-Many | `DocumentSnapshot.DocumentID` references `Document.DocumentID`. A document can have multiple snapshots. |

## 4. Column definitions

### 4.1 User

| Column | SQL Server type | Constraint / description |
|---|---|---|
| UserID | INT | Primary key; IDENTITY(1,1) |
| FirstName | NVARCHAR(50) | NOT NULL |
| LastName | NVARCHAR(50) | NOT NULL |
| Email | NVARCHAR(100) | NOT NULL; UNIQUE |

### 4.2 Document

| Column | SQL Server type | Constraint / description |
|---|---|---|
| DocumentID | INT | Primary key; IDENTITY(1,1) |
| OwnerID | INT | NOT NULL; foreign key to User.UserID |
| Title | NVARCHAR(200) | NOT NULL |
| CreatedAt | DATETIME2(6) | NOT NULL; default SYSDATETIME() |

### 4.3 Session

| Column | SQL Server type | Constraint / description |
|---|---|---|
| SessionID | INT | Primary key; IDENTITY(1,1) |
| DocumentID | INT | NOT NULL; foreign key to Document.DocumentID |
| UserID | INT | NOT NULL; foreign key to User.UserID |
| ConnectedAt | DATETIME2(6) | NOT NULL |
| LastSeenAt | DATETIME2(6) | NOT NULL; must be greater than or equal to ConnectedAt |
| Status | NVARCHAR(20) | NOT NULL; default 'Active'; allowed values: Active, Inactive |

### 4.4 EditOperation

| Column | SQL Server type | Constraint / description |
|---|---|---|
| OperationID | BIGINT | Primary key; IDENTITY(1,1) |
| DocumentID | INT | NOT NULL; foreign key to Document.DocumentID |
| SessionID | INT | NOT NULL; foreign key to Session.SessionID |
| OpType | NVARCHAR(10) | NOT NULL; allowed values: INSERT, DELETE |
| PositionIndex | INT | NOT NULL; must be greater than or equal to 0 |
| Content | NVARCHAR(MAX) | NOT NULL |
| AppliedAt | DATETIME2(6) | NOT NULL; default SYSDATETIME() |

### 4.5 DocumentSnapshot

| Column | SQL Server type | Constraint / description |
|---|---|---|
| SnapshotID | INT | Primary key; IDENTITY(1,1) |
| DocumentID | INT | NOT NULL; foreign key to Document.DocumentID |
| SnapshotContent | NVARCHAR(MAX) | NOT NULL |
| TakenAt | DATETIME2(6) | NOT NULL; default SYSDATETIME() |

## 5. Index
`IX_EditOperation_DocumentID_AppliedAt` is created on `EditOperation(DocumentID, AppliedAt)`.

## 6. Sample data included
- User: 10 rows
- Document: 10 rows
- Session: 10 rows
- EditOperation: 200 generated rows
- DocumentSnapshot: 10 rows

## 7. ER diagram
Add the final ER diagram screenshot to this folder:

`docs/er_diagram/CollabSpace_ER_Diagram.png`

The screenshot is not included yet. Add it after the ER diagram image is provided.

## 8. SQL execution order
Run the numbered SQL files in the `sql` folder in order, using SQL Server Management Studio (SSMS). Run them only against a fresh database. Do not run the insert script again on a database that already contains the sample records.
