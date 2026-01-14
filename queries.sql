-- Query 1: JOIN
-- Retrieve booking info along with customer name & vehicle name

SELECT
    b.id AS booking_id,
    u.name AS customer_name,
    v.vehicle_name,
    b.start_date,
    b.end_date,
    b.booking_status AS status
FROM bookings b
INNER JOIN users u ON b.user_id = u.id
INNER JOIN vehicles v ON b.vehicle_id = v.id;

-- Query 2: EXISTS
-- Find all vehicles that have never been booked

SELECT
    v.id AS vehicle_id,
    v.vehicle_name AS name,
    v.vehicle_type AS type,
    v.model,
    v.registration_number,
    v.rental_price_per_day,
    v.availability_status AS status
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.vehicle_id = v.id
);

-- Query 3: WHERE
-- Retrieve all available vehicles of a specific type (e.g., car)

SELECT
    id AS vehicle_id,
    vehicle_name AS name,
    vehicle_type AS type,
    model,
    registration_number,
    rental_price_per_day AS rental_price,
    availability_status AS status
FROM vehicles
WHERE availability_status = 'available'
  AND vehicle_type = 'car'; 

-- Query 4: GROUP BY + HAVING
-- Find vehicles with more than 2 bookings

SELECT
    v.vehicle_name,
    COUNT(b.id) AS total_bookings
FROM vehicles v
JOIN bookings b ON v.id = b.vehicle_id
GROUP BY v.vehicle_name
HAVING COUNT(b.id) > 2;
