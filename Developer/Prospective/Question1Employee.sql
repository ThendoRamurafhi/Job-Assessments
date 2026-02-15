-- Create the EMPLOYEE table
CREATE TABLE EMPLOYEE (
    employee_guid VARCHAR(36) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    email VARCHAR(100),
    age INT,
    birthday DATE,
    active BOOLEAN,
    street VARCHAR(100),
    postal VARCHAR(20),
    province VARCHAR(50),
    city VARCHAR(50),
    longitude DECIMAL(9,6),
    latitude DECIMAL(8,6),
    package VARCHAR(50),
    vendor VARCHAR(50),
    phone VARCHAR(20),
    package_cost DECIMAL(10,2),
    contract_start DATE,
    contract_end DATE
);

-- For MySQL:
LOAD DATA INFILE 'Employee_File.csv'
INTO TABLE EMPLOYEE
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- For PostgreSQL:
COPY EMPLOYEE FROM 'Employee_File.csv' DELIMITER ',' CSV HEADER;

-- For SQL Server:
BULK INSERT EMPLOYEE
FROM 'Employee_File.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

-- For SQLite:
.mode csv
.import Employee_File.csv EMPLOYEE