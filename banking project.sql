SELECT COUNT(*) AS Cnt_9999
FROM dbo.Transactions
WHERE AccountID = 9999;


UPDATE [dbo].[Transactions]
SET [Type] = 
    CASE
        WHEN UPPER([Type]) = 'CREDIT' THEN 'Credit'
        WHEN UPPER([Type]) = 'DEBIT' THEN 'Debit'
        ELSE 'Unknown'
    END;

    UPDATE [dbo].[Transactions]
SET [Currency] = UPPER([Currency]);

UPDATE [dbo].[accounts]
SET [Type] = UPPER([Type]);


SELECT
    t.TransactionID,
    t.AccountID AS Transaction_AccountID,
    t.TransactionDate,
    t.Type AS TransactionType,
    t.Amount,
    t.Description,
    t.Currency,
    a.AccountID AS Account_AccountID,
    a.CustomerID AS Account_CustomerID,
    a.Type AS AccountType,
    a.OpenDate,
    a.Balance,
    c.CustomerID,
    c.Name,
    c.Gender,
    c.DateOfBirth,
    c.Address,
    c.Email,
    c.Phone
INTO CombinedBankingDataset
FROM
    Transactions t
    Left JOIN Accounts a ON t.AccountID = a.AccountID
    Left JOIN Customers c ON a.CustomerID = c.CustomerID


	select * from CombinedBankingDataset


