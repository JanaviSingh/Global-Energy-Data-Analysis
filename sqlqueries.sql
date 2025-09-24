
CREATE DATABASE IF NOT EXISTS energy_data;
USE energy_data;

-- Create Table
CREATE TABLE IF NOT EXISTS energy_stats (
    country VARCHAR(100),
    year INT,
    population BIGINT,
    gdp DOUBLE,
    coal_consumption DOUBLE,
    coal_production DOUBLE,
    gas_consumption DOUBLE,
    gas_production DOUBLE,
    oil_consumption DOUBLE,
    oil_production DOUBLE,
    PRIMARY KEY (country, year)
);

-- Load CSV into Table
LOAD DATA INFILE 'C:/Users/JANAVI SINGH/Desktop/Data analysis Projects/SQL data warehouse/energy_data_cleaned.csv'
INTO TABLE energy_stats
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(country, year, population, gdp, coal_consumption, coal_production,
 gas_consumption, gas_production, oil_consumption, oil_production);

-- Check total rows
SELECT COUNT(*) AS total_rows FROM energy_stats;

-- Check first 10 rows
SELECT * FROM energy_stats LIMIT 10;

-- [1] Top 5 countries by coal consumption in 2022
SELECT country, coal_consumption
FROM energy_stats
WHERE year = 2022
ORDER BY coal_consumption DESC
LIMIT 5;

-- [2] Total energy consumption per country
SELECT country, year,
       (coal_consumption + gas_consumption + oil_consumption) AS total_energy
FROM energy_stats
ORDER BY total_energy DESC;

-- [3] Average energy consumption per capita
SELECT country, year,
       (coal_consumption + gas_consumption + oil_consumption)/population AS energy_per_capita
FROM energy_stats
ORDER BY energy_per_capita DESC;


-- [4] Basic sanity checks
-- Check first 10 rows
SELECT * FROM energy_stats LIMIT 10;

-- Count rows
SELECT COUNT(*) FROM energy_stats;

-- Distinct countries
SELECT DISTINCT country FROM energy_stats;

-- [5] Aggregate queries
-- Total coal consumption by country
SELECT country, SUM(coal_consumption) AS total_coal
FROM energy_stats
GROUP BY country
ORDER BY total_coal DESC;

-- Average GDP per year
SELECT year, AVG(gdp) AS avg_gdp
FROM energy_stats
GROUP BY year
ORDER BY year;

-- Population vs. Energy Consumption (per capita coal consumption proxy)
SELECT country, year, coal_consumption / population AS coal_per_capita
FROM energy_stats
WHERE population > 0
ORDER BY coal_per_capita DESC
LIMIT 20;

-- Yearly global oil consumption
SELECT year, SUM(oil_consumption) AS global_oil
FROM energy_stats
GROUP BY year
ORDER BY year;

-- Top 5 countries by gas production growth between 2000 and 2020
SELECT country,
       SUM(CASE WHEN year=2000 THEN gas_production ELSE 0 END) AS gas_2000,
       SUM(CASE WHEN year=2020 THEN gas_production ELSE 0 END) AS gas_2020,
       (SUM(CASE WHEN year=2020 THEN gas_production ELSE 0 END) -
        SUM(CASE WHEN year=2000 THEN gas_production ELSE 0 END)) AS growth
FROM energy_stats
WHERE year IN (2000, 2020)
GROUP BY country
ORDER BY growth DESC
LIMIT 5;

-- Countries where production > consumption for oil
SELECT country, year, oil_production, oil_consumption,
       (oil_production - oil_consumption) AS surplus
FROM energy_stats
WHERE oil_production > oil_consumption
ORDER BY surplus DESC;

-- Energy dependence ratio (consumption / production)
SELECT country, year,
       coal_consumption / NULLIF(coal_production,0) AS coal_dependence,
       gas_consumption / NULLIF(gas_production,0) AS gas_dependence,
       oil_consumption / NULLIF(oil_production,0) AS oil_dependence
FROM energy_stats
ORDER BY year, country
LIMIT 20;

-- Top 10 countries with highest average GDP & energy consumption correlation
SELECT country,
       AVG(gdp) AS avg_gdp,
       AVG(coal_consumption + gas_consumption + oil_consumption) AS avg_energy
FROM energy_stats
GROUP BY country
ORDER BY avg_gdp DESC
LIMIT 10;

-- YoY growth of coal consumption for India
SELECT year,
       coal_consumption,
       LAG(coal_consumption,1) OVER (ORDER BY year) AS prev_year,
       ROUND(((coal_consumption - LAG(coal_consumption,1) OVER (ORDER BY year)) / 
              LAG(coal_consumption,1) OVER (ORDER BY year))*100,2) AS growth_pct
FROM energy_stats
WHERE country='India'
ORDER BY year;

-- Global total energy consumption by year
SELECT year,
       SUM(coal_consumption) + SUM(gas_consumption) + SUM(oil_consumption) AS total_energy
FROM energy_stats
GROUP BY year
ORDER BY year;

-- Country with highest share of coal in total energy each year
SELECT year, country,
       (coal_consumption / (coal_consumption + gas_consumption + oil_consumption)) * 100 AS coal_share
FROM energy_stats
WHERE (coal_consumption + gas_consumption + oil_consumption) > 0
ORDER BY year, coal_share DESC
LIMIT 50;

-- 1. Global Energy Consumption Trend
SELECT year,
       SUM(coal_consumption) + SUM(gas_consumption) + SUM(oil_consumption) AS total_energy
FROM energy_stats
GROUP BY year
ORDER BY year;

-- 2. Top 10 Oil Producers
SELECT country, SUM(oil_production) AS total_oil
FROM energy_stats
GROUP BY country
ORDER BY total_oil DESC
LIMIT 10;

-- 3. Energy Dependence (Consumption > Production)
SELECT country, year,
       coal_consumption, coal_production,
       gas_consumption, gas_production,
       oil_consumption, oil_production
FROM energy_stats
WHERE (coal_consumption > coal_production)
   OR (gas_consumption > gas_production)
   OR (oil_consumption > oil_production)
ORDER BY year, country;

-- 4. YoY Growth for India (Coal)
SELECT year,
       coal_consumption,
       LAG(coal_consumption,1) OVER (ORDER BY year) AS prev_year,
       ROUND(((coal_consumption - LAG(coal_consumption,1) OVER (ORDER BY year)) /
              LAG(coal_consumption,1) OVER (ORDER BY year))*100,2) AS growth_pct
FROM energy_stats
WHERE country = 'India'
ORDER BY year;

-- 5. GDP vs Energy Consumption
SELECT country,
       ROUND(AVG(gdp),0) AS avg_gdp,
       ROUND(AVG(coal_consumption + gas_consumption + oil_consumption),0) AS avg_energy
FROM energy_stats
GROUP BY country
ORDER BY avg_gdp DESC
LIMIT 10;

-- 6. Coal Share in Energy Mix
SELECT year, country,
       ROUND((coal_consumption / 
              NULLIF((coal_consumption + gas_consumption + oil_consumption),0)) * 100,2) AS coal_share_pct
FROM energy_stats
WHERE (coal_consumption + gas_consumption + oil_consumption) > 0
ORDER BY year, coal_share_pct DESC
LIMIT 20;


