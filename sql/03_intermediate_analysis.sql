/*==============================================================
            RBI BANKING COMPLAINT ANALYSIS
            INTERMEDIATE SQL ANALYSIS
==============================================================*/

USE RBI_Banking_Analysis;
GO

/*==============================================================
Query 21 : Banks Having Above Average Complaints
Concept : HAVING + Subquery
==============================================================*/

SELECT
    Bank_Name,
    SUM(Total_Complaints) AS Total_Complaints
FROM dbo.master_dataset
GROUP BY Bank_Name
HAVING SUM(Total_Complaints) >
(
    SELECT AVG(Total_Complaints)
    FROM dbo.master_dataset
)
ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 22 : Bank Groups Having More Than 10 Banks
Concept : HAVING
==============================================================*/

SELECT
    Bank_Group,
    COUNT(DISTINCT Bank_Name) AS Total_Banks
FROM dbo.master_dataset
GROUP BY Bank_Group
HAVING COUNT(DISTINCT Bank_Name) > 10
ORDER BY Total_Banks DESC;
GO

/*==============================================================
Query 23 : Complaint Category Totals
==============================================================*/

SELECT

SUM(Deposit)            AS Deposit,
SUM(Remittance)         AS Remittance,
SUM(Cards)              AS Cards,
SUM(Loans)              AS Loans,
SUM(Charges)            AS Charges,
SUM(Pension)            AS Pension,
SUM(Commitments)        AS Commitments,
SUM(RBI_Instructions)   AS RBI_Instructions,
SUM(Notes_Coins)        AS Notes_Coins,
SUM(Others)             AS Others,
SUM(Fair_Practices)     AS Fair_Practices,
SUM(Out_of_Subject)     AS Out_of_Subject

FROM dbo.master_dataset;
GO

/*==============================================================
Query 24 : Total Complaints by Bank Type
==============================================================*/

SELECT

Bank_Type,

COUNT(*) AS Records,

SUM(Total_Complaints) AS Total_Complaints,

AVG(Total_Complaints) AS Average_Complaints,

MAX(Total_Complaints) AS Maximum_Complaints,

MIN(Total_Complaints) AS Minimum_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 25 : Total Complaints by Bank Group
==============================================================*/

SELECT

Bank_Group,

COUNT(*) AS Records,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Group

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 26 : Top 3 Banks Within Every Bank Type
==============================================================*/

SELECT TOP 3

Bank_Type,

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type,Bank_Name

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 27 : Year Having Highest Complaints
==============================================================*/

SELECT TOP 1

Year,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 28 : Year Having Lowest Complaints
==============================================================*/

SELECT TOP 1

Year,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Total_Complaints;
GO

/*==============================================================
Query 29 : Complaint Percentage Contribution of Every Bank
==============================================================*/

SELECT

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints,

ROUND(

SUM(Total_Complaints)*100.0/

(
SELECT SUM(Total_Complaints)

FROM dbo.master_dataset

)

,2)

AS Complaint_Percentage

FROM dbo.master_dataset

GROUP BY Bank_Name

ORDER BY Complaint_Percentage DESC;
GO

/*==============================================================
Query 30 : Complaint Level Classification
Concept : CASE
==============================================================*/

SELECT

Bank_Name,

Total_Complaints,

CASE

WHEN Total_Complaints >=10000 THEN 'Very High'

WHEN Total_Complaints >=5000 THEN 'High'

WHEN Total_Complaints >=1000 THEN 'Medium'

ELSE 'Low'

END AS Complaint_Level

FROM dbo.master_dataset

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 31 : Number of Banks in Each Complaint Level
==============================================================*/

SELECT

CASE

WHEN Total_Complaints >=10000 THEN 'Very High'

WHEN Total_Complaints >=5000 THEN 'High'

WHEN Total_Complaints >=1000 THEN 'Medium'

ELSE 'Low'

END AS Complaint_Level,

COUNT(*) AS Total_Banks

FROM dbo.master_dataset

GROUP BY

CASE

WHEN Total_Complaints >=10000 THEN 'Very High'

WHEN Total_Complaints >=5000 THEN 'High'

WHEN Total_Complaints >=1000 THEN 'Medium'

ELSE 'Low'

END

ORDER BY Total_Banks DESC;
GO

/*==============================================================
Query 32 : Banks Starting With 'S'
==============================================================*/

SELECT *

FROM dbo.master_dataset

WHERE Bank_Name LIKE 'S%';
GO

/*==============================================================
Query 33 : Banks Ending With 'BANK'
==============================================================*/

SELECT *

FROM dbo.master_dataset

WHERE Bank_Name LIKE '%BANK';
GO

/*==============================================================
Query 34 : Banks Containing 'INDIA'
==============================================================*/

SELECT *

FROM dbo.master_dataset

WHERE Bank_Name LIKE '%INDIA%';
GO

/*==============================================================
Query 35 : Complaints Greater Than 5000
==============================================================*/

SELECT

Year,

Bank_Name,

Total_Complaints

FROM dbo.master_dataset

WHERE Total_Complaints>5000

ORDER BY Total_Complaints DESC;
GO