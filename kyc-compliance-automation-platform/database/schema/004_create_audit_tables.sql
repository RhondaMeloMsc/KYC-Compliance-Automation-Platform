CREATE TABLE KYC_Status_Audit (
    Audit_ID INT IDENTITY PRIMARY KEY,
    Entity_ID VARCHAR(50),
    Old_Status VARCHAR(20),
    New_Status VARCHAR(20),
    Change_Reason VARCHAR(255),
    Change_Timestamp DATETIME DEFAULT GETDATE()
);
