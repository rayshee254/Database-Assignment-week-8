# Inventory Tracking System Database

## Project Description
This project is a complete relational database system designed to manage and track inventory for a business. It provides a structured way to organize products, their categories, suppliers, storage locations, and current stock levels.

The database is implemented in **MySQL** and demonstrates core principles of database design, including schema structure, data integrity constraints, and table relationships.

## Database Schema Overview
The database consists of five main tables that model the inventory business domain:

1.  **`categories`**: Stores product classifications (e.g., Electronics, Office Supplies).
2.  **`suppliers`**: Holds information about companies that supply products.
3.  **`locations`**: Represents physical places where inventory is stored (e.g., warehouses, stores).
4.  **`products`**: Contains details for each individual product item. Each product belongs to one category and is supplied by one supplier.
5.  **`inventory`**: A junction table that creates a many-to-many relationship between `products` and `locations`. It tracks the quantity of a specific product at a specific location.

## Entity-Relationship Diagram (Conceptual)
+-------------+       +-------------+       +----------+
|  categories |<----+ |   products  | +--->| suppliers |
+-------------+     | +-------------+ |    +----------+
| category_id |     | | product_id  | |    | supplier_id |
| category_name|     | | product_name| |    +-------------+
| description |     | | price       | |
+-------------+     | | category_id |>+    +----------+
| | supplier_id |>-----| locations |
| +-------------+ |    +----------+
|                 |    | location_id |
|                 |    | location_name|
+-----------------+    +-------------+
|
|  +------------+
+->|  inventory |
+------------+
| product_id |
| location_id |
| quantity   |
+------------+

## Relationships
- **One-to-Many (1:N):**
  - One `category` can have many `products`.
  - One `supplier` can supply many `products`.
- **Many-to-Many (M:N):**
  - One `product` can be stored in many `locations`.
  - One `location` can hold many `products`.
  - This relationship is resolved using the `inventory` junction table.

## Setup and Installation
1.  Ensure you have **MySQL Server** and a client (like MySQL Workbench or the command line) installed.
2.  Run the provided SQL script `inventory_system.sql` to create the database, all tables, and insert sample data.
    ```sql
    -- Execute the entire contents of the file in your MySQL client
    source /path/to/inventory_system.sql
    ```
## Features
- **Data Integrity:** Enforced through `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, and `CHECK` constraints.
- **Flexible Inventory Tracking:** Tracks stock levels for the same product across multiple locations.
- **Normalized Design:** Reduces data redundancy by separating entities into well-defined tables.
- **Sample Data:** Includes sample data for immediate testing and demonstration.

