--How many departure delay values are missing?
select count(*) as total_missing_departure_delay from flights 
WHERE departure_delay_minutes IS NULL

--How many flights have departure delays above 60 minutes?
select count(departure_delay_minutes) from flights 
where departure_delay_minutes >60