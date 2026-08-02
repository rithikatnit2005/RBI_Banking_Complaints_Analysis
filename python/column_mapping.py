"""
Column Mapping
--------------
Standardizes different RBI report column names.
"""

COLUMN_MAP = {

    # ---------- Basic ----------
    "Bank type": "Bank Type",
    "bank group": "Bank Group",
    "Total Number of Complaints Received": "Total Complaints",

    # ---------- Complaint Rates ----------
    "Complaints per 1000 Non-Card Accounts": "Complaint Rate (Non-Card)",
    "Other Than Credit/Debit Card Complaints Per 1000 Accounts": "Complaint Rate (Non-Card)",
    "Number Of Complaints Other Than Credit/Debit Card Complaints / 1000 Accounts*": "Complaint Rate (Non-Card)",

    "Complaints per 1000 Card Accounts": "Complaint Rate (Card)",
    "Credit/Debit Card Complaints Per 1000 Credit/Debit Card Accounts": "Complaint Rate (Card)",
    "Number of Credit/Debit Cards Complaints / 1000 Credit/Debit Cards Accounts @": "Complaint Rate (Card)",

    "Number Of Complaints Per Branch #": "Complaints Per Branch",
    "Complaints per Branch": "Complaints Per Branch",

    # ---------- Deposit ----------
    "Deposit Account": "Deposit",
    "Deposit Accounts": "Deposit",

    # ---------- Remittance ----------
    "Remittances": "Remittance",

    # ---------- Loans ----------
    "Loans Advances General": "Loans",
    "Loans Advances Housing": "Loans",
    "Loans And Advances": "Loans",
    "Loans and Advances": "Loans",
    "Loans And Advances General And Housing": "Loans",

    # ---------- Cards ----------
    "Credit Cards": "Cards",
    "ATM / Debit / Credit Cards": "Cards",
    "Atm/ Credit/ Debit Cards": "Cards",

    # ---------- Charges ----------
    "Charge Without Prior Notice": "Charges",
    "Charges Without Prior Notice": "Charges",
    "Levy of Charges Without Prior Notice": "Charges",

    # ---------- Commitments ----------
    "Failure on Commitments Made": "Commitments",
    "Failure on Commitments / BCSBI Code": "Commitments",

    # ---------- Fair Practices ----------
    "Fair Practices": "Fair Practices",
    "Non Observance of Fair Practices Code": "Fair Practices",
    "Non-Observance of Fair Practices Code": "Fair Practices",

    # ---------- RBI Instructions ----------
    "Recovery Agents": "RBI Instructions",
    "Recovery Agents'": "RBI Instructions",
    "DSA/Recovery Agent": "RBI Instructions",
    "Direct Selling Agents / Recovery Agents": "RBI Instructions",
    "Non-Adherence to Instructions on DSA & Recovery Agents": "RBI Instructions",

    # ---------- Notes ----------
    "Notes / Coins": "Notes & Coins",
    "Notes and Coins": "Notes & Coins",
    "Notes/Coins": "Notes & Coins",
}