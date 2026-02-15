-- Add a new column for the updated email
ALTER TABLE EMPLOYEE
ADD COLUMN new_email VARCHAR(100);

-- Update the new_email column with the modified email addresses
UPDATE EMPLOYEE
SET new_email = 
    CONCAT(
        SUBSTRING_INDEX(email, '@', 1),
        '@company.',
        SUBSTRING_INDEX(email, '.', -1)
    );

-- Verify the changes (optional)
SELECT email, new_email
FROM EMPLOYEE
LIMIT 10;

-- If the results look correct, update the original email column
UPDATE EMPLOYEE
SET email = new_email;

-- Drop the temporary new_email column
ALTER TABLE EMPLOYEE
DROP COLUMN new_email;