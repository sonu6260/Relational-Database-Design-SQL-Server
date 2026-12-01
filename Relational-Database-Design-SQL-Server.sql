
---- Project – Relational Database Design


CREATE DATABASE RelationalDB;
GO

USE RelationalDB;
GO

SELECT DB_NAME() AS CurrentDatabase;

--- 1. Understand table relationships
--Parent table
--user_has_role
--Relationship table
--user_account
--user_has_status
--Relationship table
--status
--Parent table

-- 2. Create tables using SQL Server

USE RelationalDB;
GO

-- 1. Role Table
CREATE TABLE role (
    id INT PRIMARY KEY,
    role_name VARCHAR(100)
);

-- 2. User Account Table
CREATE TABLE user_account (
    id INT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(254),
    password VARCHAR(50),
    password_salt VARCHAR(50) NULL,
    password_hash_algorithm VARCHAR(50)
);

-- 3. Status Table
CREATE TABLE status (
    id INT PRIMARY KEY,
    status_name VARCHAR(100),
    is_user_working BIT
);

-- 4. User Has Role Table
CREATE TABLE user_has_role (
    id INT PRIMARY KEY,
    role_start_time DATETIME2,
    role_end_time DATETIME2 NULL,
    user_account_id INT,
    role_id INT,

    FOREIGN KEY (user_account_id)
        REFERENCES user_account(id),

    FOREIGN KEY (role_id)
        REFERENCES role(id)
);

-- 5. User Has Status Table
CREATE TABLE user_has_status (
    id INT PRIMARY KEY,
    status_start_time DATETIME2,
    status_end_time DATETIME2 NULL,
    user_account_id INT,
    status_id INT,

    FOREIGN KEY (user_account_id)
        REFERENCES user_account(id),

    FOREIGN KEY (status_id)
        REFERENCES status(id)
);
GO

-- 3. Verify your tables

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

--- Primary Key and Foreign Key Verification

--- 1. Understand the relationship
--- Primary Key (PK): Uniquely identifies each row in a table.
--- Foreign Key (FK): Connects one table to another and ensures referenced records exist.

-- 2. Verify Primary Keys

 SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE CONSTRAINT_NAME LIKE 'PK%'
ORDER BY TABLE_NAME;

-- 3. Verify Foreign Keys

SELECT
    OBJECT_NAME(parent_object_id) AS TableName,
    name AS ForeignKeyName,
    OBJECT_NAME(referenced_object_id) AS ReferencedTable
FROM sys.foreign_keys
ORDER BY TableName;

--- Lesson 4 – Insert Data into All Five Tables

--- 1. Insert into role

INSERT INTO role (id, role_name)
VALUES
(1, 'Admin'),
(2, 'Developer');

--- 2. Insert into user_account

 INSERT INTO user_account
(id, user_name, email, password,
 password_salt, password_hash_algorithm)
VALUES
(1, 'sonu', 'sonu@example.com',
 'demo_password_1', 'salt1', 'SHA256'),

(2, 'rahul', 'rahul@example.com',
 'demo_password_2', 'salt2', 'SHA256');

 --- 3. Insert into status

 INSERT INTO status
(id, status_name, is_user_working)
VALUES
(1, 'Active', 1),
(2, 'Inactive', 0);

--- 4. Insert into user_has_role

INSERT INTO user_has_role
(id, role_start_time, role_end_time,
 user_account_id, role_id)
VALUES
(1, '2026-01-01', NULL, 1, 1),
(2, '2026-01-01', NULL, 2, 2);

--- 5. Insert into user_has_status

 INSERT INTO user_has_status
(id, status_start_time, status_end_time,
 user_account_id, status_id)
VALUES
(1, '2026-01-01', NULL, 1, 1),
(2, '2026-01-01', NULL, 2, 2);

--- Lesson 5 – Verify inserted records

SELECT 'role' AS TableName, COUNT(*) AS TotalRows
FROM role

UNION ALL

SELECT 'user_account', COUNT(*)
FROM user_account

UNION ALL

SELECT 'status', COUNT(*)
FROM status

UNION ALL

SELECT 'user_has_role', COUNT(*)
FROM user_has_role

UNION ALL

SELECT 'user_has_status', COUNT(*)
FROM user_has_status;

--- Final practical challenge – JOIN all relationships

SELECT
    UA.user_name,
    UA.email,
    R.role_name,
    S.status_name,
    S.is_user_working
FROM user_account AS UA
INNER JOIN user_has_role AS UHR
    ON UA.id = UHR.user_account_id
INNER JOIN role AS R
    ON UHR.role_id = R.id
INNER JOIN user_has_status AS UHS
    ON UA.id = UHS.user_account_id
INNER JOIN status AS S
    ON UHS.status_id = S.id;


--– Insert data into role

INSERT INTO role (id, role_name)
VALUES
(1, 'Admin'),
(2, 'Developer');

SELECT * FROM role;

--– Insert data into user_account

INSERT INTO user_account
(id, user_name, email, password,
 password_salt, password_hash_algorithm)
VALUES
(3, 'amit', 'amit@example.com',
 'demo_password_3', 'salt3', 'SHA256'),

(4, 'neha', 'neha@example.com',
 'demo_password_4', 'salt4', 'SHA256');

 SELECT *
FROM user_account;

---– Insert data into status

INSERT INTO status
(id, status_name, is_user_working)
VALUES
(1, 'Active', 1),
(2, 'Inactive', 0);


USE RelationalDB;
GO

SELECT 'role' AS TableName, COUNT(*) AS TotalRows FROM role
UNION ALL
SELECT 'user_account', COUNT(*) FROM user_account
UNION ALL
SELECT 'status', COUNT(*) FROM status
UNION ALL
SELECT 'user_has_role', COUNT(*) FROM user_has_role
UNION ALL
SELECT 'user_has_status', COUNT(*) FROM user_has_status;

SELECT
    UA.user_name,
    UA.email,
    R.role_name,
    S.status_name,
    S.is_user_working
FROM user_account AS UA
INNER JOIN user_has_role AS UHR
    ON UA.id = UHR.user_account_id
INNER JOIN role AS R
    ON UHR.role_id = R.id
INNER JOIN user_has_status AS UHS
    ON UA.id = UHS.user_account_id
INNER JOIN status AS S
    ON UHS.status_id = S.id;

    USE RelationalDB;
GO

DELETE FROM user_has_role;
DELETE FROM user_has_status;

DELETE FROM role;
DELETE FROM status;

DELETE FROM user_account;
GO

SELECT 'role' AS TableName, COUNT(*) AS TotalRows
FROM role

UNION ALL

SELECT 'user_account', COUNT(*)
FROM user_account

UNION ALL

SELECT 'status', COUNT(*)
FROM status

UNION ALL

SELECT 'user_has_role', COUNT(*)
FROM user_has_role

UNION ALL

SELECT 'user_has_status', COUNT(*)
FROM user_has_status;