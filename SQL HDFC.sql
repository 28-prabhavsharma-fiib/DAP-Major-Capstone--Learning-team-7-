
CREATE TABLE IF NOT EXISTS hdfc_loans (
    Loan_ID TEXT PRIMARY KEY,
    Loan_Purpose TEXT,
    Employment_Type TEXT,
    City_Tier TEXT,
    Monthly_Income REAL,
    Credit_Score INTEGER,
    Loan_Amount REAL,
    Interest_Rate REAL,
    EMI REAL,
    DTI_Ratio REAL,
    Disposable_Income REAL,
    Tenure_Months INTEGER,
    Repayment_Status TEXT
);


INSERT INTO hdfc_loans
VALUES
('HL001', 'Home Loan', 'Salaried', 'Tier 1',
 65000, 750, 2500000, 8.5, 22000, 35, 43000, 240, 'On Time'),

('HL002', 'Personal Loan', 'Self-Employed', 'Tier 2',
 45000, 650, 500000, 12.5, 12000, 48, 18000, 60, 'Delayed'),

('HL003', 'Car Loan', 'Salaried', 'Tier 1',
 80000, 780, 900000, 9.0, 19000, 30, 56000, 60, 'On Time'),

('HL004', 'Education Loan', 'Self-Employed', 'Tier 3',
 35000, 620, 700000, 13.0, 15000, 52, 12000, 84, 'Default');
 
 
SELECT *
FROM hdfc_loans;


SELECT Loan_ID, Loan_Amount, Interest_Rate,
       Credit_Score, Repayment_Status
FROM hdfc_loans;


SELECT DISTINCT Loan_Purpose
FROM hdfc_loans;


SELECT DISTINCT Employment_Type
FROM hdfc_loans;


SELECT Loan_ID, Loan_Amount, Interest_Rate
FROM hdfc_loans
WHERE Interest_Rate > 10;


SELECT Loan_ID, Credit_Score, Loan_Amount
FROM hdfc_loans
WHERE Credit_Score < 700;


SELECT Loan_ID, Loan_Amount, Repayment_Status
FROM hdfc_loans
WHERE Repayment_Status = 'Delayed';


SELECT Loan_ID, Employment_Type, Monthly_Income
FROM hdfc_loans
WHERE Employment_Type = 'Salaried';


SELECT Loan_ID, Loan_Amount
FROM hdfc_loans
WHERE Loan_Amount BETWEEN 500000 AND 1500000;


SELECT Loan_ID, Credit_Score
FROM hdfc_loans
WHERE Credit_Score BETWEEN 600 AND 750;


SELECT Loan_ID, Loan_Purpose, Loan_Amount
FROM hdfc_loans
WHERE Loan_Purpose IN
('Home Loan', 'Personal Loan', 'Car Loan');


SELECT Loan_ID, Loan_Purpose, Loan_Amount
FROM hdfc_loans
WHERE Loan_Purpose NOT IN
('Home Loan', 'Personal Loan');


SELECT Loan_ID, Repayment_Status
FROM hdfc_loans
WHERE Repayment_Status NOT IN
('On Time', 'Closed');








