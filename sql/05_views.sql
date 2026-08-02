/*==============================================================
            RBI BANKING COMPLAINT ANALYSIS
                    SQL VIEWS
==============================================================*/

USE RBI_Banking_Analysis;
GO

/*==============================================================
View 1 : Yearly Complaint Summary
==============================================================*/

CREATE OR ALTER VIEW vw_yearly_summary
AS
SELECT

    Year,

    SUM(Total_Complaints) AS Total_Complaints,

    COUNT(DISTINCT Bank_Name) AS Total_Banks

FROM dbo.master_dataset

GROUP BY Year;
GO

/*==============================================================
View 2 : Bank Summary
==============================================================*/

CREATE OR ALTER VIEW vw_bank_summary
AS
SELECT

    Bank_Name,

    Bank_Type,

    Bank_Group,

    SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY

Bank_Name,

Bank_Type,

Bank_Group;
GO

/*==============================================================
View 3 : Bank Type Summary
==============================================================*/

CREATE OR ALTER VIEW vw_banktype_summary
AS
SELECT

Bank_Type,

COUNT(DISTINCT Bank_Name) AS Total_Banks,

SUM(Total_Complaints) AS Total_Complaints,

AVG(Total_Complaints) AS Average_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Type;
GO

/*==============================================================
View 4 : Bank Group Summary
==============================================================*/

CREATE OR ALTER VIEW vw_bankgroup_summary
AS
SELECT

Bank_Group,

COUNT(DISTINCT Bank_Name) AS Total_Banks,

SUM(Total_Complaints) AS Total_Complaints

FROM dbo.master_dataset

GROUP BY Bank_Group;
GO

/*==============================================================
View 5 : Complaint Category Summary
==============================================================*/

CREATE OR ALTER VIEW vw_category_summary
AS
SELECT

SUM(Deposit) AS Deposit,

SUM(Remittance) AS Remittance,

SUM(Cards) AS Cards,

SUM(Loans) AS Loans,

SUM(Charges) AS Charges,

SUM(Pension) AS Pension,

SUM(Commitments) AS Commitments,

SUM(RBI_Instructions) AS RBI_Instructions,

SUM(Notes_Coins) AS Notes_Coins,

SUM(Fair_Practices) AS Fair_Practices,

SUM(Out_of_Subject) AS Out_of_Subject,

SUM(Others) AS Others

FROM dbo.master_dataset;
GO

/*==============================================================
Verify Views
==============================================================*/

SELECT * FROM vw_yearly_summary;
GO

SELECT * FROM vw_bank_summary;
GO

SELECT * FROM vw_banktype_summary;
GO

SELECT * FROM vw_bankgroup_summary;
GO

SELECT * FROM vw_category_summary;
GO