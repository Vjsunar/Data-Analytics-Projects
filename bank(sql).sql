use bank;
select * from book1sql;

-- 1 Total Loan Amount Funded
SELECT SUM(`Funded Amount`) AS TotalLoanAmountFunded
FROM bank.book1sql;

-- 2 Total Loans
SELECT COUNT(*) AS TotalLoans
FROM bank.book1sql;

-- 3 Total Collection

SELECT SUM(`Total Rec Prncp` + `Total Rrec int`) AS TotalCollection
FROM bank.book1sql;

-- 4 Total Interest

 SELECT SUM(`Total Rrec int`) AS TotalInterest
FROM bank.book1sql;

-- 5 Branch-Wise Performance

SELECT `Branch Name`,
       SUM(`Total Rrec int`) AS Interest,
       SUM(`Total Fees`) AS Fees,
       SUM(`Total Rec Prncp` + `Total Rrec int` + `Total Fees`) AS TotalRevenue
FROM bank.book1sql
GROUP BY `Branch Name`;

-- 6  State-Wise Loan

SELECT `State Name`, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY `State Name`;


-- 7  Religion-Wise Loan

SELECT Religion, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY Religion;


-- 8 Product Group-Wise Loan

SELECT `Product Code`, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY `Product Code`;

-- 9 Disbursement Trend

SELECT YEAR(`Disbursement Date`) AS Year, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY YEAR(`Disbursement Date`)
ORDER BY Year;

-- 10  Grade-Wise Loan

SELECT Grrade, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY Grrade;

-- 11 Default Loan Count

SELECT COUNT(*) AS DefaultLoanCount
FROM bank.book1sql
WHERE `Is Default Loan` = 'Yes';



-- 12  Delinquent Client Count

SELECT COUNT(DISTINCT `Client id`) AS DelinquentClientCount
FROM bank.book1sql
WHERE `Is Delinquent Loan` = 'Yes';



-- 13 Delinquent Loan Rate

SELECT ROUND(
    SUM(CASE WHEN `Is Delinquent Loan` = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2
) AS DelinquentLoanRate
FROM bank.book1sql;

-- 14 Default Loan Rate

SELECT ROUND(
    SUM(CASE WHEN `Is Default Loan` = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2
) AS DefaultLoanRate
FROM bank.book1sql;


-- 15 Loan Status-Wise Loan

SELECT `Loan Status`, COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY `Loan Status`;

-- 16 Age Group-Wise Loan

SELECT
  CASE
    WHEN Age < 25 THEN 'Under 25'
    WHEN Age BETWEEN 25 AND 35 THEN '25–35'
    WHEN Age BETWEEN 36 AND 50 THEN '36–50'
    ELSE 'Above 50'
  END AS AgeGroup,
  COUNT(*) AS LoanCount
FROM bank.book1sql
GROUP BY AgeGroup;

-- 17 Loan Maturity

SELECT 
  `Client id`,
  `Term`,
  `Disbursement Date`,
  TIMESTAMPDIFF(MONTH, `Disbursement Date`, CURDATE()) AS MonthsElapsed,
  `Term` - TIMESTAMPDIFF(MONTH, `Disbursement Date`, CURDATE()) AS MonthsRemaining
FROM bank.book1sql;

-- 18 No Verified Loans

SELECT COUNT(*) AS UnverifiedLoanCount
FROM bank.book1sql
WHERE `Verification Status` IS NULL OR `Verification Status` = 'No';