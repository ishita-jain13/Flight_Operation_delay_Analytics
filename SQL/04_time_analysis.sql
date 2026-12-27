-- Q21. Cumulative flights by scheduled departure hour

SELECT
    scheduled_departure_hour,
    COUNT(*) AS hourly_flights,
    SUM(COUNT(*)) OVER (
        ORDER BY scheduled_departure_hour
    ) AS cumulative_flights
FROM flights
GROUP BY scheduled_departure_hour
ORDER BY scheduled_departure_hour;


-- Q22. Month-over-month average departure delay

WITH monthly_delay AS (
    SELECT
        month,
        AVG(departure_delay_minutes) AS avg_delay
    FROM flights
    GROUP BY month
)
SELECT
    month,
    ROUND(avg_delay, 2) AS avg_delay,
    ROUND(
        LAG(avg_delay) OVER (ORDER BY month), 2
    ) AS previous_month_delay
FROM monthly_delay
ORDER BY month;

-- Q28. Average late-aircraft delay by departure hour

SELECT
    scheduled_departure_hour,
    ROUND(AVG(late_aircraft_delay_minutes), 2)
        AS avg_late_aircraft_delay
FROM flights
WHERE late_aircraft_delay_minutes IS NOT NULL
GROUP BY scheduled_departure_hour
ORDER BY avg_late_aircraft_delay DESC;


-- Q29. Weekday-wise cancellation percentage

SELECT
    day_of_week,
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
GROUP BY day_of_week
ORDER BY cancellation_percentage DESC;

-- Q34. Months where average departure delay increased

WITH monthly_delay AS (
    SELECT
        month,
        AVG(departure_delay_minutes) AS avg_delay
    FROM flights
    GROUP BY month
),
monthly_comparison AS (
    SELECT
        month,
        avg_delay,
        LAG(avg_delay) OVER (
            ORDER BY month
        ) AS previous_month_delay
    FROM monthly_delay
)
SELECT
    month,
    ROUND(avg_delay, 2) AS avg_delay,
    ROUND(previous_month_delay, 2) AS previous_month_delay,
    ROUND(avg_delay - previous_month_delay, 2)
        AS delay_difference
FROM monthly_comparison
WHERE avg_delay > previous_month_delay
ORDER BY month;