--How many total flights are in the dataset?
SELECT COUNT(*) FROM flights;

--2	How many unique flight IDs exist?
SELECT COUNT(DISTINCT flight_id)
FROM flights;

--	How many unique airlines exist?
select count(distinct(airline_name)) as total_Airline from flights

--What is the distribution of flight statuses?
SELECT
    status,
    COUNT(*) AS total_flights
FROM flights
GROUP BY status
ORDER BY total_flights DESC;