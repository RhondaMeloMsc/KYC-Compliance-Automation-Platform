CREATE TABLE KYC_Document (
    Document_ID VARCHAR(50) PRIMARY KEY,
    Entity_ID VARCHAR(50),
    Document_Type VARCHAR(50),
    Expiration_Date DATE,
    Verification_Status VARCHAR(20)
);
