CREATE PROCEDURE sp_Run_KYC_Compliance_Check
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Today DATE = GETDATE();

    UPDATE E
    SET KYC_Status = 'NON-COMPLIANT'
    FROM KYC_Entity E
    WHERE EXISTS (
        SELECT 1 FROM KYC_Document D
        WHERE D.Entity_ID = E.Entity_ID
          AND D.Expiration_Date < @Today
    );
END;
