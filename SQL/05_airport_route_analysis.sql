--Which departure hour has the highest average delay?
select scheduled_departure_hour,avg(departure_delay_minutes) as highest_departure_delay from flights 
group by scheduled_departure_hour
order by highest_departure_delay desc 
limit 1

-- Top 5 routes with highest average departure delay

SELECT
    route,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_delay,
    COUNT(*) AS total_flights
FROM flights
WHERE departure_delay_minutes IS NOT NULL
GROUP BY route
ORDER BY avg_delay DESC
LIMIT 5;


-- Top 5 origin airports by average arrival delay

SELECT
    origin_airport,
    ROUND(AVG(arrival_delay_minutes), 2) AS avg_arrival_delay
FROM flights
WHERE arrival_delay_minutes IS NOT NULL
GROUP BY origin_airport
ORDER BY avg_arrival_delay DESC
LIMIT 5;

--Total cancelled flights by origin airport

SELECT
    origin_airport,
    COUNT(*) AS cancelled_flights
FROM flights
WHERE status = 'cancelled'
GROUP BY origin_airport
ORDER BY cancelled_flights DESC;

--  Routes with high departure and arrival delays
-- Using completed flights for a consistent comparison

SELECT
    route,
    COUNT(*) AS total_flights,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_departure_delay,
    ROUND(AVG(arrival_delay_minutes), 2) AS avg_arrival_delay
FROM flights
WHERE status = 'completed'
GROUP BY route
HAVING AVG(departure_delay_minutes) > 20
   AND AVG(arrival_delay_minutes) > 15
ORDER BY avg_departure_delay DESC;

-- Airline and airport performance

SELECT
    airline_name,
    origin_airport,
    COUNT(*) AS total_flights,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_delay
FROM flights
WHERE departure_delay_minutes IS NOT NULL
GROUP BY airline_name, origin_airport
ORDER BY avg_delay DESC;
