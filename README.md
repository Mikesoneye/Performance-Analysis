# Performance Analysis
## Project Overview
### This project provides a performance analysis of Toman BikeShare to support data-driven decision-making and evaluate whether a price increase should be considered for the following year. SQL was used to prepare and transform the data, while Power BI was used to build an interactive dashboard that tracks key performance indicators (KPIs) and business trends.
### The analysis answers four key business questions:
- Hourly revenue patterns
- Profit and revenue trends over time
- Seasonal revenue performance
- Rider demographics

### Based on these insights, strategic recommendations were provided regarding pricing for the next year.
## Data Sources  
The dataset was sourced from [github](https://github.com/Gaelim/YT_bike_share) and consists of three tables. The `bike_share_yr_0` table contains 17,290 records across 15 columns, while `bike_share_yr_1` contains 17,468 records with the same schema. The third table, `cost_table`, contains pricing and cost information with 3 columns and 2 rows.
## Tools
- SQL- Database creation, joining and merging of tables
- Power BI - Visualization
## Data Cleaning and Preparation
- The three dataset were downoladed into the local storage of my laptop. 
- A MySQL database was created to store the datasets before data preparation began.
```sql
CREATE DATABASE project2;
USE project2;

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
```
- The  `bike_share_yr_0` and `bike_share_yr_1` tables were imported into mysql server using LOCAL DATA LOCAL INFILE as shown above, while the `cost_table` was imported using MySQL Workbench Table Data Import Wizard.
- The `dteday` column was initially stored as a string and converted to the DATE data type using

<img width="475" height="74" alt="Capture p1" src="https://github.com/user-attachments/assets/a3ccc560-c1d5-4ae5-824c-a46071e1e765" />

  
- `bike_share_yr_0` and `bike_share_yr_1` tables were merged using Union all and joined with `cost_table` using LEFT JOIN. New columns such as `revenue` and `profit` were created for easy performance analysis
- A total of 9 columns plus the 2 newly created columns were selected for analysis so as to optimize query and thereafter exported to Power BI for visualization. The query is here below:
```sql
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
```
- On Power BI, the values on `yr` column were re-interpreted using the conditional column on power query editor. The 0 value was interpreted as 2021 while value 1 was interpreted as 2022
<img width="858" height="42" alt="Capture 13" src="https://github.com/user-attachments/assets/37157cc4-2404-4703-8bb2-4dbc95a26f90" />

## Exploratory Data Analysis
The exploratory data analysis focused on identifying patterns in rider activity, revenue generation, and profitability across different time periods. Particular attention was given to seasonality, hourly demand, weekly trends, and customer demographics to uncover insights that would support pricing decisions.

## Data Analysis
Power Bi was used to visualize the analysis. The Matrix table chart was used to display the hourly (8am - 9pm) average sales revenue per week with the days of the week represented by numbers from 0 - 6 (Sunday to Saturday)

<img width="395" height="433" alt="Capture 14" src="https://github.com/user-attachments/assets/eb1bd127-55a3-4b02-b3c5-e37a0cb1329f" />

 A measure for determing the profit margin was created
  
<img width="600" height="37" alt="Capture 15" src="https://github.com/user-attachments/assets/874cb3ae-db5e-4534-815a-3d94f4fa550b" />

Line and column chart was used to display the average profit and average revenue trend over time with drill down of the date through year, month and day

<img width="640" height="265" alt="Capture 17" src="https://github.com/user-attachments/assets/c531077f-398e-43c6-96c6-029b12419590" />

Clustered bar chart was used to display the sum of revenue by season and donut chart for displaying the Rider's demographics.

<img width="653" height="263" alt="18" src="https://github.com/user-attachments/assets/b8bf5f1c-e6d6-4a80-a601-9fde9ad5e991" />

## Resuits and findings
- Revenue generally increased from Wednesday through Saturday, with peak earnings occurring during the morning commute (around 8:00 AM) and evening commute (4:00 PM–7:00 PM), suggesting that commuting patterns influence revenue generation.
- Revenue was highest during the second and third quarters, indicating stronger seasonal demand during these periods.
- Registered riders accounted for over 70% of the total customer base

## Recommendations 
- Since a 25% price increase led to a astronomical increase in demand, I will recommend a conservation price increase of 10-15% so as to avoid price ceiling which might cause a drop in demand and the increase could be used to test the market response.
- Market research should be considered to understand the market environment, customer satisfaction level before considering a competitive price changes.
- Price segementation strategy can be deployed between registered and casual users.
<img width="596" height="423" alt="Capture 20" src="https://github.com/user-attachments/assets/6848fb12-c06c-4891-8d8c-30f4069a743c" />

## Limitations
- The `season` column contains numerical values (1–4) without accompanying documentation, limiting the interpretation of seasonal trends.
- The `weekday` column is encoded as values from 0 to 6, but the dataset does not specify whether the sequence begins with Sunday or Monday. For this analysis, the values were assumed to represent Sunday through Saturday.
