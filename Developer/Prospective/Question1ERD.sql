-- Create SERVICE_PROVIDER table
CREATE TABLE SERVICE_PROVIDER (
    service_provider_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- Create LOCATION table
CREATE TABLE LOCATION (
    location_id INT PRIMARY KEY,
    street VARCHAR(100),
    postal VARCHAR(20),
    province VARCHAR(50),
    city VARCHAR(50),
    longitude DECIMAL(9,6),
    latitude DECIMAL(8,6)
);

-- Create PACKAGE table
CREATE TABLE PACKAGE (
    package_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    service_provider_id INT,
    FOREIGN KEY (service_provider_id) REFERENCES SERVICE_PROVIDER(service_provider_id)
);

-- Create EMPLOYEE table
CREATE TABLE EMPLOYEE (
    employee_guid VARCHAR(36) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    age INT,
    birthday DATE,
    active BOOLEAN,
    contract_start DATE,
    contract_end DATE,
    location_id INT,
    package_id INT,
    FOREIGN KEY (location_id) REFERENCES LOCATION(location_id),
    FOREIGN KEY (package_id) REFERENCES PACKAGE(package_id)
);

-- Create PHONE_EVENT table
CREATE TABLE PHONE_EVENT (
    event_id INT PRIMARY KEY,
    employee_guid VARCHAR(36),
    phone VARCHAR(20),
    event_type VARCHAR(50),
    timestamp DATETIME,
    service_provider_id INT,
    FOREIGN KEY (employee_guid) REFERENCES EMPLOYEE(employee_guid),
    FOREIGN KEY (service_provider_id) REFERENCES SERVICE_PROVIDER(service_provider_id)
);