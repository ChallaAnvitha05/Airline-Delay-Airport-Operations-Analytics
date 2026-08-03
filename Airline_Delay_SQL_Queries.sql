CREATE DATABASE airline_delay_analytics;
USE airline_delay_analytics;

CREATE TABLE Airlines_cleaned (
    id INT,
    Airline VARCHAR(10),
    Flight INT,
    AirportFrom VARCHAR(10),
    AirportTo VARCHAR(10),
    DayOfWeek INT,
    Time INT,
    Length INT,
    Delay INT
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Airlines_cleaned.csv'
INTO TABLE airlines_cleaned
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(id, Airline, Flight, AirportFrom, AirportTo, DayOfWeek, Time, Length, Delay);

SELECT COUNT(*) FROM Airlines_cleaned;

SELECT * FROM Airlines_cleaned
LIMIT 10;

-- Query 1 — Total Flights
SELECT COUNT(*) AS Total_Flights
FROM Airlines_cleaned;

-- Query 2 — Total Delayed Flights
SELECT COUNT(*) AS Delayed_Flights
FROM Airlines_cleaned
WHERE Delay = 1;

-- Query 3 — Total On-Time Flights
SELECT COUNT(*) AS On_Time_Flights
FROM Airlines_cleaned
WHERE Delay = 0;

-- Query 4 — Delay Percentage
SELECT
ROUND(
SUM(Delay) * 100.0 / COUNT(*),
2
) AS Delay_Percentage
FROM Airlines_cleaned;

-- Query 5 — Flights by Airline
SELECT Airline,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY Airline
ORDER BY Total_Flights DESC;

-- Query 6 — Delayed Flights by Airline
SELECT Airline,
COUNT(*) AS Delayed_Flights
FROM Airlines_cleaned
WHERE Delay = 1
GROUP BY Airline
ORDER BY Delayed_Flights DESC;

-- Query 7 — Delay Rate by Airline
SELECT
Airline,
COUNT(*) AS Total_Flights,
SUM(Delay) AS Delayed_Flights,
ROUND(SUM(Delay)*100.0/COUNT(*),2) AS Delay_Rate
FROM Airlines_cleaned
GROUP BY Airline
ORDER BY Delay_Rate DESC;

-- Query 8 – Flights by Departure Airport
SELECT AirportFrom,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportFrom
ORDER BY Total_Flights DESC;

-- Query 9 – Flights by Arrival Airport
SELECT AirportTo,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportTo
ORDER BY Total_Flights DESC;

-- Query 10 – Top 10 Busiest Departure Airports
SELECT AirportFrom,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportFrom
ORDER BY Total_Flights DESC
LIMIT 10;

-- Query 11 – Top 10 Busiest Arrival Airports
SELECT AirportTo,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportTo
ORDER BY Total_Flights DESC
LIMIT 10;

-- Query 12 – Flights by Day of Week
SELECT DayOfWeek,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY DayOfWeek
ORDER BY DayOfWeek;

-- Query 13 – Delayed Flights by Day of Week
SELECT DayOfWeek,
COUNT(*) AS Delayed_Flights
FROM Airlines_cleaned
WHERE Delay = 1
GROUP BY DayOfWeek
ORDER BY DayOfWeek;

-- Query 14 – Delay Percentage by Day of Week
SELECT
DayOfWeek,
COUNT(*) AS Total_Flights,
SUM(Delay) AS Delayed_Flights,
ROUND(SUM(Delay)*100.0/COUNT(*),2) AS Delay_Percentage
FROM Airlines_cleaned
GROUP BY DayOfWeek
ORDER BY DayOfWeek;

-- Query 15 – Average Flight Duration by Airline
SELECT
Airline,
ROUND(AVG(Length),2) AS Avg_Flight_Duration
FROM Airlines_cleaned
GROUP BY Airline
ORDER BY Avg_Flight_Duration DESC;

-- Query 16 – Average Flight Duration by Departure Airport
SELECT
AirportFrom,
ROUND(AVG(Length),2) AS Avg_Duration
FROM Airlines_cleaned
GROUP BY AirportFrom
ORDER BY Avg_Duration DESC;

-- Query 17 – Average Flight Duration by Arrival Airport
SELECT
AirportTo,
ROUND(AVG(Length),2) AS Avg_Duration
FROM Airlines_cleaned
GROUP BY AirportTo
ORDER BY Avg_Duration DESC;

-- Query 18 – Flights by Departure Hour
SELECT
Time,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY Time
ORDER BY Time;

-- Query 19 – Delayed Flights by Departure Hour
SELECT
Time,
COUNT(*) AS Delayed_Flights
FROM Airlines_cleaned
WHERE Delay = 1
GROUP BY Time
ORDER BY Time;

-- Query 20 – Delay Percentage by Departure Hour
SELECT
Time,
COUNT(*) AS Total_Flights,
SUM(Delay) AS Delayed_Flights,
ROUND(SUM(Delay)*100.0/COUNT(*),2) AS Delay_Percentage
FROM Airlines_cleaned
GROUP BY Time
ORDER BY Delay_Percentage DESC;

-- Query 21 – Top 10 Longest Average Flight Routes
SELECT
AirportFrom,
AirportTo,
ROUND(AVG(Length),2) AS Avg_Flight_Length
FROM Airlines_cleaned
GROUP BY AirportFrom, AirportTo
ORDER BY Avg_Flight_Length DESC
LIMIT 10;

-- Query 22 – Top 10 Routes with the Most Flights
SELECT
AirportFrom,
AirportTo,
COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportFrom, AirportTo
ORDER BY Total_Flights DESC
LIMIT 10;

-- Query 23 – Airlines with Delay Rate Greater Than 50%
SELECT
    Airline,
    COUNT(*) AS Total_Flights,
    SUM(Delay) AS Delayed_Flights,
    ROUND(SUM(Delay) * 100.0 / COUNT(*), 2) AS Delay_Rate
FROM Airlines_cleaned
GROUP BY Airline
HAVING Delay_Rate > 50
ORDER BY Delay_Rate DESC;

-- Query 24 – Categorize Flights Using CASE
SELECT
    Delay,
    CASE
        WHEN Delay = 1 THEN 'Delayed'
        ELSE 'On Time'
    END AS Flight_Status,
    COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY Delay;

-- Query 25 – Rank Airlines by Total Flights
SELECT
    Airline,
    COUNT(*) AS Total_Flights,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS Airline_Rank
FROM Airlines_cleaned
GROUP BY Airline;

-- Query 26 – Top 5 Airlines by Delay Rate
SELECT
    Airline,
    ROUND(SUM(Delay) * 100.0 / COUNT(*), 2) AS Delay_Rate
FROM Airlines_cleaned
GROUP BY Airline
ORDER BY Delay_Rate DESC
LIMIT 5;

-- Query 27 – Top 5 Departure Airports with Most Flights
SELECT
    AirportFrom,
    COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportFrom
ORDER BY Total_Flights DESC
LIMIT 5;

-- Query 28 – Top 5 Arrival Airports with Most Flights
SELECT
    AirportTo,
    COUNT(*) AS Total_Flights
FROM Airlines_cleaned
GROUP BY AirportTo
ORDER BY Total_Flights DESC
LIMIT 5;