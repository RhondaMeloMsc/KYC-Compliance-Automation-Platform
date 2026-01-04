CREATE TABLE KYC_Entity (
    Entity_ID VARCHAR(50) PRIMARY KEY,
    Entity_Type VARCHAR(30),
    Jurisdiction VARCHAR(50),
    Risk_Rating VARCHAR(10),
    KYC_Status VARCHAR(20),
    Last_Review_Date DATE,
    Next_Review_Due DATE,
    Created_At DATETIME DEFAULT GETDATE()
);
