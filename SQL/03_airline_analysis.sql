--Which airport has the highest average departure delay?
select origin_airport,avg(departure_delay_minutes) as highest_departure_delay from flights 
group by origin_airport
order by highest_departure_delay desc 
limit 1

--Categorise flights as Early, On Time, Minor Delay and Major Delay.
select flight_id,(
case when arrival_delay_minutes <0 then 'Early'
     when arrival_delay_minutes =0 then 'On Time'
	 when arrival_delay_minutes between 1 and 20 then 'Minor Delay'
	 when arrival_delay_minutes >20 then 'Major Delay' 
	 else 'Missing'
end 
) as delay_series 
from flights

--Which airlines have average departure delays above the overall average?
select airline_name , avg(departure_delay_minutes) from flights 
group by airline_name 
having avg(departure_delay_minutes) >(select avg(departure_delay_minutes) from flights )

--  Rank airlines by average departure delay

SELECT
    airline_name,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_delay,
    RANK() OVER (
        ORDER BY AVG(departure_delay_minutes) DESC
    ) AS airline_rank
FROM flights
GROUP BY airline_name
ORDER BY airline_rank;

--  Compare airline average with overall average

SELECT
    airline_name,
    ROUND(AVG(departure_delay_minutes), 2) AS airline_avg_delay,
    ROUND(
        (SELECT AVG(departure_delay_minutes) FROM flights), 2
    ) AS overall_avg_delay
FROM flights
GROUP BY airline_name
ORDER BY airline_avg_delay DESC;

--  Airlines above overall average departure delay

SELECT
    airline_name,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_delay
FROM flights
GROUP BY airline_name
HAVING AVG(departure_delay_minutes) >
       (SELECT AVG(departure_delay_minutes) FROM flights)
ORDER BY avg_delay DESC;

--  Airline-wise cancellation percentage

SELECT
    airline_name,
    COUNT(*) AS total_flights,
    COUNT(*) FILTER (
        WHERE status = 'cancelled'
    ) AS cancelled_flights,
    ROUND(
        COUNT(*) FILTER (WHERE status = 'cancelled') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage
FROM flights
GROUP BY airline_name
ORDER BY cancellation_percentage DESC;

-- Classify airlines by average departure delay

SELECT
    airline_name,
    ROUND(AVG(departure_delay_minutes), 2) AS avg_delay,
    CASE
        WHEN AVG(departure_delay_minutes) < 10
            THEN 'Low Delay'
        WHEN AVG(departure_delay_minutes) <= 15
            THEN 'Moderate Delay'
        ELSE 'High Delay'
    END AS delay_category
FROM flights
GROUP BY airline_name
ORDER BY avg_delay DESC;


-- Airline summary using CTEs and JOIN

WITH flight_summary AS (
    SELECT
        airline_name,
        COUNT(*) AS total_flights,
        ROUND(AVG(departure_delay_minutes), 2) AS avg_delay
    FROM flights
    GROUP BY airline_name
),
cancellation_summary AS (
    SELECT
        airline_name,
        COUNT(*) AS cancelled_flights
    FROM flights
    WHERE status = 'cancelled'
    GROUP BY airline_name
)
SELECT
    f.airline_name,
    f.total_flights,
    f.avg_delay,
    COALESCE(c.cancelled_flights, 0) AS cancelled_flights
FROM flight_summary f
LEFT JOIN cancellation_summary c
    ON f.airline_name = c.airline_name
ORDER BY f.total_flights DESC;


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


-- Top 3 airlines by average departure delay for each weekday

WITH airline_weekday AS (
    SELECT
        day_of_week,
        airline_name,
        ROUND(AVG(departure_delay_minutes), 2) AS avg_delay
    FROM flights
    GROUP BY day_of_week, airline_name
),
ranked_airlines AS (
    SELECT
        day_of_week,
        airline_name,
        avg_delay,
        RANK() OVER (
            PARTITION BY day_of_week
            ORDER BY avg_delay DESC
        ) AS airline_rank
    FROM airline_weekday
)
SELECT
    day_of_week,
    airline_name,
    avg_delay,
    airline_rank
FROM ranked_airlines
WHERE airline_rank <= 3
ORDER BY day_of_week, airline_rank;