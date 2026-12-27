--Which cancellation reason occurs most frequently?
select cancellation_reason, count(*) as total_count from flights 
where cancellation_reason is not null
group by cancellation_reason
order by total_count desc 

-- Q24. Total delay minutes by delay cause

SELECT
    'Carrier Delay' AS delay_cause,
    SUM(carrier_delay_minutes) AS total_delay_minutes
FROM flights

UNION ALL

SELECT
    'Weather Delay',
    SUM(weather_delay_minutes)
FROM flights

UNION ALL

SELECT
    'NAS Delay',
    SUM(nas_delay_minutes)
FROM flights

UNION ALL

SELECT
    'Security Delay',
    SUM(security_delay_minutes)
FROM flights

UNION ALL

SELECT
    'Late Aircraft Delay',
    SUM(late_aircraft_delay_minutes)
FROM flights;