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