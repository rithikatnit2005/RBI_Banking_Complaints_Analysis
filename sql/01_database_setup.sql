/*==============================================================
                RBI BANKING COMPLAINT ANALYSIS
                  DATABASE SETUP SCRIPT
==============================================================*/

-- ============================================================
-- Create Database
-- ============================================================

IF NOT EXISTS
(
    SELECT *
    FROM sys.databases
    WHERE name = 'RBI_Banking_Analysis'
)
BEGIN
    CREATE DATABASE RBI_Banking_Analysis;
END
GO

USE RBI_Banking_Analysis;
GO

/*==============================================================
Check Current Database
==============================================================*/

SELECT DB_NAME() AS Current_Database;
GO

/*==============================================================
Verify Imported Table
==============================================================*/

SELECT *
FROM INFORMATION_SCHEMA.TABLES;
GO

/*==============================================================
Verify Row Count
==============================================================*/

SELECT COUNT(*) AS Total_Records
FROM dbo.master_dataset;
GO

/*==============================================================
View Table Structure
==============================================================*/

EXEC sp_help 'dbo.master_dataset';
GO

/*==============================================================
Display Sample Records
==============================================================*/

SELECT TOP 10 *
FROM dbo.master_dataset;
GO