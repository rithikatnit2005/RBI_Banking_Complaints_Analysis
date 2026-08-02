/*==============================================================
                RBI BANKING COMPLAINT ANALYSIS
                BASIC SQL ANALYSIS
==============================================================*/

USE RBI_Banking_Analysis;
GO

/*==============================================================
Query 1 : Total Number of Records
==============================================================*/

SELECT COUNT(*) AS Total_Records
FROM dbo.master_dataset;
GO

/*==============================================================
Query 2 : Total Number of Years Covered
==============================================================*/

SELECT COUNT(DISTINCT Year) AS Total_Years
FROM dbo.master_dataset;
GO

/*==============================================================
Query 3 : List All Years
==============================================================*/

SELECT DISTINCT Year
FROM dbo.master_dataset
ORDER BY Year;
GO

/*==============================================================
Query 4 : Total Number of Banks
==============================================================*/

SELECT COUNT(DISTINCT Bank_Name) AS Total_Banks
FROM dbo.master_dataset;
GO

/*==============================================================
Query 5 : Total Number of Bank Types
==============================================================*/

SELECT COUNT(DISTINCT Bank_Type) AS Total_Bank_Types
FROM dbo.master_dataset;
GO

/*==============================================================
Query 6 : Total Number of Bank Groups
==============================================================*/

SELECT COUNT(DISTINCT Bank_Group) AS Total_Bank_Groups
FROM dbo.master_dataset;
GO

/*==============================================================
Query 7 : Total Complaints Across All Years
==============================================================*/

SELECT
    SUM(Total_Complaints) AS Total_Complaints
FROM dbo.master_dataset;
GO

/*==============================================================
Query 8 : Average Complaints Per Record
==============================================================*/

SELECT
    AVG(Total_Complaints) AS Average_Complaints
FROM dbo.master_dataset;
GO

/*==============================================================
Query 9 : Maximum Complaints Recorded
==============================================================*/

SELECT
    MAX(Total_Complaints) AS Maximum_Complaints
FROM dbo.master_dataset;
GO

/*==============================================================
Query 10 : Minimum Complaints Recorded
==============================================================*/

SELECT
    MIN(Total_Complaints) AS Minimum_Complaints
FROM dbo.master_dataset;
GO

/*==============================================================
Query 11 : Total Complaints by Year
==============================================================*/

SELECT

    Year,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Year;
GO

/*==============================================================
Query 12 : Top 10 Banks by Complaints
==============================================================*/

SELECT TOP 10

    Bank_Name,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Name

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 13 : Complaints by Bank Type
==============================================================*/

SELECT

    Bank_Type,

    SUM(Total_Complaints) AS Total_Complaints,

    AVG(Total_Complaints) AS Average_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 14 : Complaints by Bank Group
==============================================================*/

SELECT

    Bank_Group,

    SUM(Total_Complaints) AS Total_Complaints,

    COUNT(DISTINCT Bank_Name) AS Number_of_Banks

FROM dbo.master_dataset

GROUP BY Bank_Group

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 15 : Top 5 Years with Highest Complaints
==============================================================*/

SELECT TOP 5

    Year,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 16 : Bottom 5 Years with Lowest Complaints
==============================================================*/

SELECT TOP 5

    Year,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Total_Complaints ASC;
GO

/*==============================================================
Query 17 : Number of Banks in Each Bank Type
==============================================================*/

SELECT

    Bank_Type,

    COUNT(DISTINCT Bank_Name) AS Total_Banks

FROM dbo.master_dataset

GROUP BY Bank_Type

ORDER BY Total_Banks DESC;
GO

/*==============================================================
Query 18 : Number of Banks in Each Bank Group
==============================================================*/

SELECT

    Bank_Group,

    COUNT(DISTINCT Bank_Name) AS Total_Banks

FROM dbo.master_dataset

GROUP BY Bank_Group

ORDER BY Total_Banks DESC;
GO

/*==============================================================
Query 19 : Total Complaints by Bank
==============================================================*/

SELECT

    Bank_Name,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Name

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 20 : Top 20 Complaint Records
==============================================================*/

SELECT TOP 20 *

FROM dbo.master_dataset

ORDER BY Total_Complaints DESC;
GO