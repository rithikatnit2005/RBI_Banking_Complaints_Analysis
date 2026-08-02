/*==============================================================
            RBI BANKING COMPLAINT ANALYSIS
            ADVANCED SQL ANALYSIS
==============================================================*/

USE RBI_Banking_Analysis;
GO

/*==============================================================
Query 36 : Rank Banks Every Year
Concept : RANK()
==============================================================*/

WITH BankRank AS
(
    SELECT

        Year,

        Bank_Name,

        SUM(Total_Complaints) AS Total_Complaints,

        RANK() OVER
        (
            PARTITION BY Year
            ORDER BY SUM(Total_Complaints) DESC
        ) AS Rank_No

    FROM dbo.master_dataset

    GROUP BY Year,Bank_Name
)

SELECT *

FROM BankRank

ORDER BY Year,Rank_No;
GO

/*==============================================================
Query 37 : Top 5 Banks Every Year
==============================================================*/

WITH BankRank AS
(
    SELECT

        Year,

        Bank_Name,

        SUM(Total_Complaints) AS Total_Complaints,

        RANK() OVER
        (
            PARTITION BY Year
            ORDER BY SUM(Total_Complaints) DESC
        ) AS Rank_No

    FROM dbo.master_dataset

    GROUP BY Year,Bank_Name
)

SELECT *

FROM BankRank

WHERE Rank_No<=5

ORDER BY Year,Rank_No;
GO

/*==============================================================
Query 38 : Dense Rank of Banks
==============================================================*/

SELECT

Year,

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints,

DENSE_RANK() OVER
(
PARTITION BY Year
ORDER BY SUM(Total_Complaints) DESC
) AS Dense_Rank

FROM dbo.master_dataset

GROUP BY Year,Bank_Name;
GO

/*==============================================================
Query 39 : Row Number
==============================================================*/

SELECT

Year,

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints,

ROW_NUMBER() OVER
(
PARTITION BY Year
ORDER BY SUM(Total_Complaints) DESC
) AS Row_No

FROM dbo.master_dataset

GROUP BY Year,Bank_Name;
GO

/*==============================================================
Query 40 : Previous Year's Complaints
Concept : LAG()
==============================================================*/

WITH YearSummary AS
(
SELECT

Year,

SUM(Total_Complaints) AS Complaints

FROM dbo.master_dataset

GROUP BY Year
)

SELECT

Year,

Complaints,

LAG(Complaints)
OVER(ORDER BY Year) AS Previous_Year

FROM YearSummary;
GO

/*==============================================================
Query 41 : Year over Year Growth
==============================================================*/

WITH YearSummary AS
(
SELECT

Year,

SUM(Total_Complaints) AS Complaints

FROM dbo.master_dataset

GROUP BY Year
)

SELECT

Year,

Complaints,

LAG(Complaints)
OVER(ORDER BY Year) AS Previous_Year,

Complaints-

LAG(Complaints)
OVER(ORDER BY Year)

AS Growth

FROM YearSummary;
GO

/*==============================================================
Query 42 : Running Total of Complaints
==============================================================*/

WITH YearSummary AS
(
SELECT

Year,

SUM(Total_Complaints) AS Complaints

FROM dbo.master_dataset

GROUP BY Year
)

SELECT

Year,

Complaints,

SUM(Complaints)

OVER
(
ORDER BY Year
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
)

AS Running_Total

FROM YearSummary;
GO

/*==============================================================
Query 43 : Top Bank in Every Bank Type
==============================================================*/

WITH RankedBanks AS
(
SELECT

Bank_Type,

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints,

ROW_NUMBER() OVER
(
PARTITION BY Bank_Type
ORDER BY SUM(Total_Complaints) DESC
)

AS RN

FROM dbo.master_dataset

GROUP BY Bank_Type,Bank_Name
)

SELECT *

FROM RankedBanks

WHERE RN=1;
GO

/*==============================================================
Query 44 : Top Bank in Every Bank Group
==============================================================*/

WITH RankedBanks AS
(
SELECT

Bank_Group,

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints,

ROW_NUMBER() OVER
(
PARTITION BY Bank_Group
ORDER BY SUM(Total_Complaints) DESC
)

AS RN

FROM dbo.master_dataset

GROUP BY Bank_Group,Bank_Name
)

SELECT *

FROM RankedBanks

WHERE RN=1;
GO

/*==============================================================
Query 45 : Bank With Maximum Complaints Overall
==============================================================*/

SELECT TOP 1

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Name

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Query 46 : Year With Highest Average Complaints
==============================================================*/

SELECT TOP 1

Year,

AVG(Total_Complaints) AS Average_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Average_Complaints DESC;
GO

/*==============================================================
Query 47 : Top Complaint Categories by Year
==============================================================*/

SELECT

Year,

SUM(Deposit) AS Deposit,

SUM(Remittance) AS Remittance,

SUM(Cards) AS Cards,

SUM(Loans) AS Loans,

SUM(Charges) AS Charges,

SUM(Pension) AS Pension,

SUM(Commitments) AS Commitments

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Year;
GO

/*==============================================================
Query 48 : Complaint Percentage by Bank Type
==============================================================*/

SELECT

Bank_Type,

SUM(Total_Complaints) AS Complaints,

ROUND(

SUM(Total_Complaints)*100.0/

(
SELECT SUM(Total_Complaints)

FROM dbo.master_dataset
)

,2)

AS Percentage

FROM dbo.master_dataset

GROUP BY Bank_Type

ORDER BY Percentage DESC;
GO

/*==============================================================
Query 49 : Banks With Complaints Greater Than Their
Bank Type Average
==============================================================*/

WITH AvgType AS
(
SELECT

Bank_Type,

AVG(Total_Complaints) AS Avg_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type
)

SELECT

m.Bank_Name,

m.Bank_Type,

m.Total_Complaints

FROM dbo.master_dataset m

JOIN AvgType a

ON

m.Bank_Type=a.Bank_Type

WHERE

m.Total_Complaints>a.Avg_Complaints

ORDER BY m.Total_Complaints DESC;
GO

/*==============================================================
Query 50 : Yearly Complaint Ranking
==============================================================*/

SELECT

Year,

SUM(Total_Complaints) AS Complaints,

RANK()

OVER

(
ORDER BY SUM(Total_Complaints) DESC
)

AS Overall_Rank

FROM dbo.master_dataset

GROUP BY Year;
GO