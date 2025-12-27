# Vehicle Rental System – Database Design & SQL Queries

## Overview & Objectives
This assignment is designed to evaluate the understanding of database
table design, Entity Relationship Diagrams (ERD), and SQL queries.
The project is based on a simplified Vehicle Rental System.

By completing this assignment, the following concepts are demonstrated:
- Designing ERDs with One-to-One, One-to-Many, and Many-to-One relationships
- Understanding primary keys and foreign keys
- Writing SQL queries using JOIN, EXISTS, WHERE, GROUP BY, and HAVING clauses

---

## Database Design & Business Logic

The system manages the following entities:
- Users
- Vehicles
- Bookings

### Users Table
- Stores user role (Admin or Customer)
- Stores name, email, password, and phone number
- Each email is unique to prevent duplicate accounts

### Vehicles Table
- Stores vehicle name, type (car/bike/truck), and model
- Registration number is unique
- Stores rental price per day
- Tracks availability status (available, rented, maintenance)

### Bookings Table
- Stores which user made the booking (linked to Users table)
- Stores which vehicle was booked (linked to Vehicles table)
- Stores rental start date and end date
- Stores booking status (pending, confirmed, completed, cancelled)
- Stores total cost of the booking

---

## Part 1: ERD Design

The Entity Relationship Diagram (ERD) includes the following tables:
- Users
- Vehicles
- Bookings

### Relationships
- **One to Many:** User → Bookings  
  One user can make multiple bookings.
- **Many to One:** Bookings → Vehicle  
  Multiple bookings can reference the same vehicle.
- **One to One (Logical):**  
  Each booking is connected to exactly one user and one vehicle.

The ERD clearly shows primary keys, foreign keys, relationship cardinality,
and status fields.

---
## Part 2: SQL Queries

All required SQL queries are written based on the designed schema and
included in the `queries.sql` file.

### Queries Included
1. INNER JOIN – Retrieve booking information with customer and vehicle details
2. NOT EXISTS – Find vehicles that have never been booked
3. WHERE – Retrieve available vehicles of a specific type
4. GROUP BY & HAVING – Find vehicles with more than two bookings

---
## Conclusion
This project demonstrates a well-structured relational database design
for a Vehicle Rental System. It follows real-world business logic,
ensures data integrity, and uses standard SQL queries to retrieve
meaningful information.