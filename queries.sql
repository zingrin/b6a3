-- Query 1: INNER JOIN
-- Retrieve booking info with customer name and vehicle name
SELECT 
  u.name AS customer_name,
  v.vehicle_name,
  b.start_date,
  b.end_date,
  b.status,
  b.total_cost
FROM bookings b
INNER JOIN users u ON b.user_id = u.user_id
INNER JOIN vehicles v ON b.vehicle_id = v.vehicle_id;


-- Query 2: NOT EXISTS
-- Find vehicles that have never been booked
SELECT *
FROM vehicles v
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings b
  WHERE b.vehicle_id = v.vehicle_id
);


-- Query 3: WHERE
-- Retrieve all available cars
SELECT *
FROM vehicles
WHERE type = 'car'
AND availability_status = 'available';


-- Query 4: GROUP BY & HAVING
-- Vehicles with more than 2 bookings
SELECT 
  v.vehicle_name,
  COUNT(b.booking_id) AS total_bookings
FROM vehicles v
JOIN bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY v.vehicle_name
HAVING COUNT(b.booking_id) > 2;
