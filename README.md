# 💊 Tata 1mg – SQL Data Analysis Project | MySQL

## 📌 Project Overview

This project focuses on designing and analyzing a healthcare e-commerce database inspired by Tata 1mg using **MySQL 8.0**.

The database contains simulated data covering pharmacy orders, customers, products, laboratory bookings, consultations, and geographical information.

The main objective is to build a relational database and perform SQL-based analysis to understand business performance, customer behavior, product sales, order trends, and healthcare service operations.

**Note:** This project uses simulated data for educational purposes and is not affiliated with Tata 1mg.

## 🎯 Project Objectives

- Design a relational database using MySQL.
- Understand relationships between customers, products, orders, and healthcare services.
- Analyze customer demographics and acquisition channels.
- Evaluate product sales and category performance.
- Track order status and delivery performance.
- Analyze laboratory bookings and collection status.
- Evaluate doctor consultation trends and revenue.
- Generate meaningful business insights using SQL queries.

## 🛠️ Tools & Technologies

- **MySQL 8.0** – Database creation and management.
- **SQL** – Data querying and analysis.
- **MySQL Workbench** – Database development and query execution.

## 🗄️ Database Schema

The database name is `tata1mg_db`.

It consists of the following 9 relational tables:

| Table Name | Description |
|---|---|
| cities | Stores city, state, region, and express delivery information. |
| customers | Stores customer details, demographics, and acquisition channels. |
| products | Contains product names, categories, brands, and pricing. |
| orders | Stores customer orders, payment modes, and delivery information. |
| order_items | Contains individual products purchased in each order. |
| lab_tests | Stores laboratory test details and prices. |
| phlebotomists | Contains phlebotomist details and assigned cities. |
| lab_bookings | Stores customer laboratory booking information. |
| consultations | Contains customer consultation details and fees. |

## 📊 Database Relationships

The database follows a relational structure with one-to-many relationships:

- Cities → Customers
- Cities → Phlebotomists
- Customers → Orders
- Orders → Order Items
- Products → Order Items
- Customers → Lab Bookings
- Lab Tests → Lab Bookings
- Phlebotomists → Lab Bookings
- Customers → Consultations

Primary keys and foreign keys maintain data integrity and establish relationships between tables.

## 📅 Dataset Information

- **Database Period:** 01 January 2025 – 31 October 2026
- **Database:** tata1mg_db
- **SQL Version:** MySQL 8.0+
- **Data Type:** Simulated educational data
- **Storage Engine:** InnoDB
- **Character Set:** utf8mb4

## 🔍 SQL Analysis Areas

The database supports analysis across the following business areas:

### 1. Customer Analysis
- Customer distribution by city and state.
- Customer demographics by age group and gender.
- Customer acquisition channel analysis.
- Customer signup trends.

### 2. Product Analysis
- Product category performance.
- Branded vs Generic product analysis.
- Product pricing and discount analysis.
- Product substitution analysis.

### 3. Order & Sales Analysis
- Total orders and revenue.
- Monthly and yearly sales trends.
- Delivered, cancelled, and returned orders.
- Express vs Standard delivery analysis.
- Payment mode distribution.

### 4. Laboratory Booking Analysis
- Total laboratory bookings.
- Collected, missed, and rescheduled bookings.
- Popular laboratory tests.
- Phlebotomist performance.
- City-wise laboratory revenue.

### 5. Consultation Analysis
- Total consultations.
- Audio, Video, and Chat consultation analysis.
- Specialty-wise consultation trends.
- Completed vs Cancelled consultations.
- Consultation revenue.

## 💡 Business Insights

Using SQL queries, this project can help answer business questions such as:

- Which cities generate the highest order revenue?
- Which product categories perform best?
- What percentage of orders are delivered, cancelled, or returned?
- Which customer acquisition channel brings the most customers?
- How many customers prefer generic medicines?
- Which laboratory tests are booked most frequently?
- Which phlebotomists handle the highest number of collected bookings?
- Which medical specialties generate the highest consultation revenue?

## 📚 SQL Concepts Demonstrated

- Database Creation and Management
- CREATE, DROP, and USE
- Primary Keys and Foreign Keys
- Constraints (CHECK, UNIQUE, NOT NULL)
- One-to-Many Relationships
- INNER JOIN and LEFT JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- Window Functions
- Date and Time Functions
- Business KPI Calculations

## 🚀 How to Run the Project

1. Install MySQL 8.0 or later.
2. Open MySQL Workbench or MySQL Command Line Client.
3. Open the SQL project file.
4. Execute the SQL script to create the database and tables.
5. Load the simulated dataset if provided separately.
6. Execute SQL queries to perform business analysis.

## 👨‍💻 Author

**Prasanna Bakal**

Aspiring Data Analyst | SQL Developer

- GitHub: https://github.com/pabakal0202-ai
