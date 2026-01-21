# Vehicle Rental System 

## Overview
In this assignment, a Vehicle Rental System database was designed and implemented using relational database concepts. The work focuses on proper database modeling, relationships, and SQL query implementation using PostgreSQL.

---

## ERD Design
An Entity Relationship Diagram (ERD) was created to represent the structure of the Vehicle Rental System. The ERD includes the following entities:

- Users
- Vehicles
- Bookings

The relationships were designed as:
- One-to-Many relationship between Users and Bookings
- Many-to-One relationship between Bookings and Vehicles
- Each booking is logically connected to exactly one user and one vehicle

The ERD clearly shows primary keys and foreign key relationships to ensure data integrity.

---

## Database Schema
Based on the ERD, tables were created in PostgreSQL using appropriate data types, primary keys, foreign keys, and constraints. Default values and uniqueness constraints were also applied where necessary.

---

## SQL Queries
Several SQL queries were written to demonstrate understanding of core SQL concepts, including:
- INNER JOIN to retrieve booking details along with user and vehicle information
- NOT EXISTS to find vehicles that have never been booked
- WHERE clause to filter vehicles based on availability and type
- GROUP BY and HAVING clauses to analyze booking counts per vehicle

These queries were tested using sample data inserted into the database.

---

## Viva Video 
A video presentation (viva) was recorded to explain:
- What is a foreign key and why is it important in relational databases?
- What is the difference between WHERE and HAVING clauses in SQL?
- What is a primary key and what are its characteristics?
- What is the difference between INNER JOIN and LEFT JOIN in SQL?

---

## Conclusion
This assignment demonstrates practical understanding of relational database design, ERD modeling, foreign key relationships, and SQL querying using PostgreSQL.
