--What is the average departure delay?
select avg(departure_delay_minutes) as avg_departure_delay from flights 
where status = 'completed'

--What is the average arrival delay?
select avg(arrival_delay_minutes) as avg_arrival_delay from flights 
where status = 'completed'


--Which airline has the highest average departure delay?
SELECT airline_name, COUNT(flight_id) as total_flights, avg(departure_delay_minutes) as highest_departure_delay from flights 
group by airline_name
order by highest_departure_delay desc 
limit 1;

--	Which weekday has the highest and lowest average departure delay?
select day_of_week,avg(departure_delay_minutes) as highest_departure_delay from flights
group by day_of_week
order by highest_departure_delay desc 
limit 1;

select day_of_week,avg(departure_delay_minutes) as lowest_departure_delay from flights
group by day_of_week
order by lowest_departure_delay asc 
limit 1;