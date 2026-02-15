# Database challenges
## Question 1

![alt text](ERD.png)

1. For Employees
```sql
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
```

2. For Network service providers
```sql
-- Create a table for phone events
CREATE TABLE PHONE_EVENT (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    service_provider VARCHAR(50),
    phone VARCHAR(20),
    event_type VARCHAR(50),
    event_date DATE,
    event_timestamp TIMESTAMP
);

-- Import commands for each service provider's CSV file

-- For Cell C
LOAD DATA INFILE 'Cellc_Event_Details.csv'
INTO TABLE PHONE_EVENT
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(phone, event_type, @event_date, @event_timestamp)
SET 
    service_provider = 'Cell C',
    event_date = STR_TO_DATE(@event_date, '%Y-%m-%d'),
    event_timestamp = STR_TO_DATE(@event_timestamp, '%Y-%m-%d %H:%i:%s');

-- For Vodacom
LOAD DATA INFILE 'Vodacom_Event_Details.csv'
INTO TABLE PHONE_EVENT
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(phone, event_type, @event_date, @event_timestamp)
SET 
    service_provider = 'Vodacom',
    event_date = STR_TO_DATE(@event_date, '%Y-%m-%d'),
    event_timestamp = STR_TO_DATE(@event_timestamp, '%Y-%m-%d %H:%i:%s');

-- For MTN
LOAD DATA INFILE 'MTN_Event_Details.csv'
INTO TABLE PHONE_EVENT
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(phone, event_type, @event_date, @event_timestamp)
SET 
    service_provider = 'MTN',
    event_date = STR_TO_DATE(@event_date, '%Y-%m-%d'),
    event_timestamp = STR_TO_DATE(@event_timestamp, '%Y-%m-%d %H:%i:%s');

-- Verify the imported data
SELECT service_provider, COUNT(*) as event_count
FROM PHONE_EVENT
GROUP BY service_provider;

SELECT * FROM PHONE_EVENT LIMIT 5;
```

3. For ERD
```sql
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
```

## Question 2

```sql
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
```

# Back-end Code Challenges
## Question 1

```csharp
public static string Likes(List<string> names)
{
    switch (names.Count)
    {
        case 0:
            return "no one likes this";
        case 1:
            return $"{names[0]} likes this";
        case 2:
            return $"{names[0]} and {names[1]} like this";
        case 3:
            return $"{names[0]}, {names[1]} and {names[2]} like this";
        default:
            return $"{names[0]}, {names[1]} and {names.Count - 2} others like this";
    }
}
```

## Question 2
```csharp
public interface IRobotService
{
    Robot BuildRobot(RobotType type, List<Part> parts);
}

public interface ICarService
{
    Car BuildCar(CarType type, List<Part> parts);
}

public interface IPartsService
{
    List<Part> GetParts(RobotType type);
    List<Part> GetParts(CarType type);
}

public class Factory
{
    private readonly IRobotService _robotService;
    private readonly IPartsService _partsService;
    private readonly ICarService _carService;
    
    public Factory(IRobotService robotService, IPartsService partsService, ICarService carService)
    {
        _robotService = robotService ?? throw new ArgumentNullException(nameof(robotService));
        _partsService = partsService ?? throw new ArgumentNullException(nameof(partsService));
        _carService = carService ?? throw new ArgumentNullException(nameof(carService));
    }

    public Robot BuildRobot(RobotType robotType)
    {
        try
        {
            var parts = _partsService.GetParts(robotType);
            return _robotService.BuildRobot(robotType, parts);
        }
        catch (Exception ex)
        {
            // Log the exception
            Console.WriteLine($"Error building robot: {ex.Message}");
            return null;
        }
    }

    public Car BuildCar(CarType carType)
    {
        try
        {
            var parts = _partsService.GetParts(carType);
            return _carService.BuildCar(carType, parts);
        }
        catch (Exception ex)
        {
            // Log the exception
            Console.WriteLine($"Error building car: {ex.Message}");
            return null;
        }
    }
}

public enum RobotType
{
    RoboticDog,
    RoboticCat,
    RoboticDrone,
    RoboticCar
}

public enum CarType
{
    Toyota,
    Ford,
    Opel,
    Honda
}
```

# Front-end Code Challenges
## Question 1

1. * The ```firstDiv``` ill be Red 
   * The ```secondDiv``` will be Orange
2. 
    ```javascript
    document.getElementById('firstDiv').style.backgroundColor = 'pink';
    ```
3. 
    ```javascript
    document.getElementById('secondDiv').classList.add('yellow-card');
    ```

## Question 2

1. It will be True because the comparison operator ```==``` in javascript performs type coersion which makes javascript to convert the values being compared to the same type to check equality.
2. Add another ```=```
    ```javascript
    function compareIt(num1, num2) {
        return num1 === num2;
    }
    ```

## Question 3

1. To make a web page mobile-friendly, I usually use CSS Media queries.
    ```css
    /* Default styles for desktop */
    body {
        font-size: 16px;
        margin: 20px;
    }

    /* Styles for tablets */
    @media screen and (max-width: 768px) {
        body {
            font-size: 14px;
            margin: 10px;
        }
    }

    /* Styles for mobile phones */
    @media screen and (max-width: 480px) {
        body {
            font-size: 12px;
            margin: 5px;
        }
    }
    ```
2. There are multiple benefits and reasons for bundling ```js``` scripts into one file, like:
    * Combining multiple ```.js``` files into one reduces the number of HTTP requests made by the browser, improving page load times.
    * A single bundled file is typically minified (whitespace and comments removed), which reduces the file size and improves loading speed.
    * When scripts are bundled, the browser only needs to download one file and can cache it, reducing the need to reload it for future visits.
3. * You need to compile Sass into regular CSS using a Sass compiler. This can be done manually or automatically using build tools.
   * Once you have compiled the Sass file into CSS, include the CSS file in your HTML.
4. To ensure that modern JavaScript (ES6/7 and beyond) works in older browsers that may not support the latest syntax, you can use a tool like Babel to transpile the code into a version that is compatible with older browsers.