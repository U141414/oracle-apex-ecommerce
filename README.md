# Oracle APEX E-Commerce Database

This repository contains a complete Oracle APEX database schema for an e-commerce application, including DDL (Data Definition Language), DML (Data Manipulation Language) with dummy data, and complex SQL queries.

## Project Overview

This project provides a fully functional e-commerce database schema designed for Oracle APEX. It includes:

- **Database Schema (DDL)**: Table definitions for customers, products, orders, reviews, and categories
- **Sample Data (DML)**: Realistic dummy data for testing and development
- **Complex Queries**: Advanced SQL queries for business intelligence and reporting

## File Structure

```
oracle_apex_ecommerce/
├── ecommerce_ddl.sql           # Database schema creation script
├── ecommerce_dml.sql           # Sample data insertion script
├── ecommerce_complex_queries.sql # Advanced SQL queries
└── README.md                     # This file
```

## Database Schema

### Tables

1. **CUSTOMERS**: Stores customer information (name, email, address, etc.)
2. **CATEGORIES**: Product categories (Electronics, Books, Apparel, etc.)
3. **PRODUCTS**: Product details (name, description, price, stock, etc.)
4. **ORDERS**: Customer orders with status tracking
5. **ORDER_ITEMS**: Junction table linking orders to products
6. **REVIEWS**: Product reviews with ratings

### Key Features

- **Primary Keys**: All tables have primary keys using Oracle IDENTITY columns
- **Foreign Keys**: Referential integrity between related tables
- **Constraints**: Check constraints for data validation (e.g., order status, ratings)
- **Indexes**: Performance indexes on frequently queried columns
- **Views**: Pre-built views for common queries (e.g., V_ORDER_DETAILS)
- **Functions**: PL/SQL functions for business logic (e.g., GET_PRODUCT_AVG_RATING)

## Sample Data

The DML script includes:

- **5 Customers**: Arabic names with realistic contact information
- **5 Product Categories**: Electronics, Books, Apparel, Home & Kitchen, Sports
- **7 Products**: Various products across different categories with prices and stock levels
- **5 Orders**: Customer orders with different statuses (PENDING, PROCESSING, SHIPPED, DELIVERED)
- **7 Order Items**: Product items within orders with quantities and prices
- **6 Reviews**: Customer reviews with ratings (1-5 stars)

## Complex Queries

The query file includes:

1. **Top 5 Best-Selling Products**: Identifies the most popular products by quantity sold
2. **Customer Spending Analysis**: Finds customers with multiple orders and their total spending
3. **Category Average Ratings**: Calculates average product ratings by category
4. **Monthly Revenue Report**: Generates revenue data for the last 6 months
5. **Low Stock Alert**: Identifies products with low inventory that were recently ordered
6. **Highest Spending Customer**: Finds the customer with the largest single order
7. **Unordered Products**: Lists products that have never been ordered

## How to Use

### Prerequisites

- Oracle Database 11g or later
- Oracle APEX 5.0 or later
- SQL*Plus or any Oracle SQL client

### Setup Instructions

1. **Create the Schema**:
   ```sql
   @ecommerce_ddl.sql
   ```

2. **Insert Sample Data**:
   ```sql
   @ecommerce_dml.sql
   ```

3. **Run Queries**:
   ```sql
   @ecommerce_complex_queries.sql
   ```

### Using with Oracle APEX

1. Log in to your Oracle APEX workspace
2. Create a new application or use an existing one
3. Create forms and reports based on the tables defined in the schema
4. Use the provided queries for dashboard and reporting pages
5. Customize the schema and queries as needed for your specific requirements

## Customization

You can easily customize this schema by:

- Adding more columns to existing tables
- Creating additional tables for features like payments, shipping, or inventory management
- Modifying the sample data to match your business requirements
- Creating additional views and functions for specific business logic

## License

This project is provided as-is for educational and development purposes.

## Author

Created for Oracle APEX E-Commerce Database Development

## Support

For questions or issues, please refer to the Oracle APEX documentation:
- [Oracle APEX Documentation](https://docs.oracle.com/en/database/oracle/apex/)
- [Oracle SQL Reference](https://docs.oracle.com/en/database/oracle/oracle-database/)
