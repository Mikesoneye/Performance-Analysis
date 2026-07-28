CREATE DATABASE project2;
USE project2;

CREATE TABLE bike_year_0 (
dteday VARCHAR(20),
season INT,
yr INT,
mnth INT,
hr INT,
holiday INT,
weekday INT,
workingday INT,
weathersit INT,
temp INT,
atemp INT,
hum INT,
windspeed INT,
rider_type VARCHAR(20),
riders INT
);

LOAD DATA LOCAL INFILE "C:/Users/paragon/Downloads/bike_share_yr_0.csv"
INTO TABLE bike_year_0 FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 ROWS;

SET SQL_SAFE_UPDATES = 0;
UPDATE bike_year_0 SET dteday = STR_TO_DATE(dteday, '%d/%m/%Y');


SELECT * FROM bike_year_0;
DESCRIBE bike_year_0;

-- CREATE ANOTHER TABLE FOR BIKE_YEAR_1
CREATE TABLE bike_year_1 (
dteday VARCHAR(20),
season INT,
yr INT,
mnth INT,
hr INT,
holiday INT,
weekday INT,
workingday INT,
weathersit INT,
temp INT,
atemp INT,
hum INT,
windspeed INT,
rider_type VARCHAR(20),
riders INT
);

LOAD DATA LOCAL INFILE "C:/Users/paragon/Downloads/bike_share_yr_1.csv"
INTO TABLE bike_year_1 FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 ROWS;

SELECT * FROM bike_year_1;
UPDATE bike_year_1 SET dteday = STR_TO_DATE(dteday, '%d/%m/%Y');
DESCRIBE bike_year_1;

-- CREATE ANOTHER TABLE AND IMPORT THE NEXT DATA
CREATE TABLE cost_table (yr INT, price INT, COGS INT);
SELECT * FROM cost_table;

-- merge 1 and 2 table together and join with cost_table 
WITH bike AS (
SELECT * FROM bike_year_0
UNION ALL
SELECT * FROM bike_year_1)
SELECT 
dteday,
season,
a.yr,
weekday,
hr,
rider_type,
riders,
price,
COGS,
riders * price AS revenue,
(riders * price) - (COGS * riders) AS profit FROM bike a
LEFT JOIN cost_table b
ON a.yr = b.yr;

