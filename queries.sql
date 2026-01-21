-- Query 1: JOIN
-- Retrieve booking information along with:
-- Customer name
-- Vehicle name

select b.booking_id,
b.user_id, b.vehicle_id,
b.start_date,
b.end_date,
b.status,b.total_cost,
v.name ,
u.name as customer_name from bookings as b 
inner join vehicles as v on b.vehicle_id = v.vehicle_id
inner join users as u on b.user_id = u.user_id



--------------------------------------

-- Query 2: EXISTS
-- Find all vehicles that have never been booked.

-- Concepts used: NOT EXISTS


select * from vehicles as v 
  where not exists (
  select *
  from bookings as b where 
  b.vehicle_id = v.vehicle_id
  )


------------------------------------
-- Query 3: WHERE
-- Retrieve all available vehicles of a specific type (e.g. cars).

-- Concepts used: SELECT, WHERE



select * from vehicles where type = 'car' and status = 'available'








----------------------------------------
-- Query 4: GROUP BY and HAVING
-- Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.

-- Concepts used: GROUP BY, HAVING, COUNT


select
  v.vehicle_id,
  v.name,
  v.registration_number,
  v.type,
  count(b.vehicle_id)
from
  vehicles as v
  join bookings as b on v.vehicle_id = b.vehicle_id
group by
  b.vehicle_id,
  v.vehicle_id,
  v.name,
  v.registration_number,
  v.type
having
  count(b.vehicle_id) > 2