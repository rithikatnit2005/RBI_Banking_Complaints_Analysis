/*==============================================================
            RBI BANKING COMPLAINT ANALYSIS
                BUSINESS INSIGHTS
==============================================================*/

USE RBI_Banking_Analysis;
GO

/*==============================================================
Business Question 1
Which bank received the highest complaints?
==============================================================*/

SELECT TOP 1

Bank_Name,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Name

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Business Question 2
Which bank type contributes the highest complaints?
==============================================================*/

SELECT

Bank_Type,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Business Question 3
Which bank group contributes the highest complaints?
==============================================================*/

SELECT

Bank_Group,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Group

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Business Question 4
Which year recorded the maximum complaints?
==============================================================*/

SELECT TOP 1

Year,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Year

ORDER BY Total_Complaints DESC;
GO

/*==============================================================
Business Question 5
Which complaint category dominates?
==============================================================*/

SELECT

SUM(Deposit) AS Deposit,

SUM(Remittance) AS Remittance,

SUM(Cards) AS Cards,

SUM(Loans) AS Loans,

SUM(Charges) AS Charges,

SUM(Pension) AS Pension,

SUM(Commitments) AS Commitments,

SUM(RBI_Instructions) AS RBI_Instructions,

SUM(Fair_Practices) AS Fair_Practices,

SUM(Notes_Coins) AS Notes_Coins,

SUM(Out_of_Subject) AS Out_of_Subject,

SUM(Others) AS Others

FROM dbo.master_dataset;
GO

/*==============================================================
Business Question 6
Top 5 Banks Every Year
==============================================================*/

WITH Ranked AS
(
SELECT

Year,

Bank_Name,

SUM(Total_Complaints) AS Complaints,

RANK()

OVER
(
PARTITION BY Year

ORDER BY SUM(Total_Complaints) DESC
)

AS Rank_No

FROM dbo.master_dataset

GROUP BY Year,Bank_Name
)

SELECT *

FROM Ranked

WHERE Rank_No<=5

ORDER BY Year,Rank_No;
GO

/*==============================================================
Business Question 7
Public vs Private Banks
==============================================================*/

SELECT

Bank_Type,

AVG(Total_Complaints) AS Average_Complaints,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type;
GO

/*==============================================================
Business Question 8
Complaint Growth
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

OVER(ORDER BY Year)

AS Previous_Year,

Complaints-

LAG(Complaints)

OVER(ORDER BY Year)

AS Growth

FROM YearSummary;
GO