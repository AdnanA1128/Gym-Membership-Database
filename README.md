
# Gym Membership Management Database

## Project Overview

A MySQL relational database designed to manage gym memberships, class registrations, trainers, payments, and operational reporting across multiple gym locations.

## Project Highlights

- 8 relational database tables
- 9 foreign key constraints
- 29 sample data records
- 6 business reporting queries
- 2 gym locations

## Technologies Used

- MySQL
- SQL
- MySQL Workbench

## Database Structure

| Table | Description |
|---|---|
| Location | Gym locations and contact information |
| MembershipPlan | Membership pricing and promotions |
| Member | Member information |
| MemberInfo | Membership dates and status |
| Trainer | Trainer information and specializations |
| Class | Class schedules and capacity |
| ClassRegistration | Class enrollment and attendance status |
| Transactions | Payments and promotional transactions |

## Business Reporting Queries

| Query | Business Purpose |
|---|---|
| Q1 | Monitor class capacity and identify overbooking |
| Q2 | Retrieve class registration records |
| Q3 | Analyze membership plans and membership status |
| Q4 | Track promotional usage and associated revenue |
| Q5 | Generate class registration rosters for trainers |
| Q6 | Compare enrollment volumes across classes |

Capacity and enrollment count queries exclude cancelled registrations and no-shows.

## Technical Skills Demonstrated

- Relational database design
- Primary and foreign keys
- Referential integrity
- Multi-table joins
- INNER JOIN and LEFT JOIN
- Aggregate functions (COUNT and SUM)
- Conditional logic using CASE
- GROUP BY and ORDER BY
- Date functions and data filtering

## Repository Structure

- gym_membership_database.sql - Database schema, sample data, and reporting queries
- README.md - Project documentation

## How to Run

1. Install MySQL Server and MySQL Workbench.
2. Connect to a local MySQL server.
3. Open gym_membership_database.sql.
4. Execute the complete SQL script.
5. Review the results of the six reporting queries.

**Warning:** The script drops and recreates GymRegistrationDB. Run it in a test environment.

## Project Purpose

This academic project demonstrates the application of relational database design and SQL analytics to practical business operations, including membership management, capacity monitoring, and revenue reporting.

