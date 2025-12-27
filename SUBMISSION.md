# Vehicle Rental System

## ERD Design
**ERD Link:**  
https://drawsql.app/teams/zink-2/diagrams/vehicles-mangement

The ERD represents a simplified Vehicle Rental System where users can
book vehicles for a specific time period. The design clearly shows
primary keys, foreign keys, and relationship cardinalities.

---

## Tables Included

### Users
Stores information about system users such as customers and admins.
Each user has a unique ID and email address.

### Vehicles
Stores vehicle details including vehicle name, type, registration number,
rental price, and availability status.

### Bookings
Acts as a bridge between Users and Vehicles.
It stores booking details such as rental dates, booking status,
and total cost.

---

## Relationships

- **Users → Bookings : One to Many (1:N)**  
  One user can make multiple bookings, but each booking belongs to
  only one user.

- **Bookings → Vehicles : Many to One (N:1)**  
  Multiple bookings can be made for the same vehicle over time,
  but each booking is associated with only one vehicle.

This design ensures proper relational integrity and reflects
real-world vehicle rental scenarios.

---

## SQL Queries
All required SQL queries are included in the `queries.sql` file:

- **INNER JOIN** – Retrieve booking information along with customer
  and vehicle details.
- **NOT EXISTS** – Find vehicles that have never been booked.
- **WHERE** – Retrieve available vehicles of a specific type.
- **GROUP BY & HAVING** – Identify vehicles with more than two bookings.

---

## Notes
This database design supports real-world business logic such as:
- Preventing duplicate users using unique email constraints
- Tracking vehicle availability
- Maintaining booking history
- Ensuring proper relationships using primary and foreign keys

The schema is normalized, scalable, and suitable for a basic
Vehicle Rental System.
