CREATE PROCEDURE sp_Detect_Beneficial_Owner_Changes
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE E
    SET KYC_Status = 'REVIEW-DUE'
    FROM KYC_Entity E
    WHERE EXISTS (
        SELECT 1 FROM KYC_BeneficialOwner BO
        WHERE BO.Entity_ID = E.Entity_ID
          AND BO.Last_Validated_Date < DATEADD(DAY, -365, GETDATE())
    );
END;
