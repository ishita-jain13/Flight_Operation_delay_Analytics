-- Consolidated operational report using multiple CTEs

WITH flight_summary AS (
    SELECT
        COUNT(*) AS total_flights,
        ROUND(AVG(departure_delay_minutes), 2)
            AS avg_departure_delay,
        ROUND(AVG(arrival_delay_minutes), 2)
            AS avg_arrival_delay,
        COUNT(*) FILTER (
            WHERE status = 'cancelled'
        ) AS cancelled_flights,
        ROUND(
            COUNT(*) FILTER (WHERE status = 'cancelled') * 100.0
            / NULLIF(COUNT(*), 0),
            2
        ) AS cancellation_percentage
    FROM flights
),
aircraft_summary AS (
    SELECT
        ROUND(AVG(late_aircraft_delay_minutes), 2)
            AS avg_late_aircraft_delay
    FROM flights
)
SELECT
    f.total_flights,
    f.avg_departure_delay,
    f.avg_arrival_delay,
    f.cancelled_flights,
    f.cancellation_percentage,
    a.avg_late_aircraft_delay
FROM flight_summary f
CROSS JOIN aircraft_summary a;