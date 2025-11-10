# Oracle APEX E-Commerce Database - Complete Documentation

## Table of Contents

1. [Database Architecture](#database-architecture)
2. [Table Specifications](#table-specifications)
3. [Relationships and Constraints](#relationships-and-constraints)
4. [Sample Data Overview](#sample-data-overview)
5. [Complex Queries Explanation](#complex-queries-explanation)
6. [Implementation Guide](#implementation-guide)

---

## Database Architecture

### Schema Design Principles

The e-commerce database follows a normalized relational design with the following principles:

- **Third Normal Form (3NF)**: Eliminates data redundancy and ensures data integrity
- **Referential Integrity**: Foreign keys enforce relationships between tables
- **Scalability**: Design supports growth in customers, products, and orders
- **Performance**: Indexes on frequently queried columns for faster retrieval

### Entity-Relationship Diagram (Conceptual)

```
CUSTOMERS (1) ──────── (M) ORDERS
                            │
                            │ (1)
                            │
                        (M) ORDER_ITEMS (M)
                            │
                            │
                        PRODUCTS (1)
                            │
                            └── (M) REVIEWS
                            │
                            └── (1) CATEGORIES
```

---

## Table Specifications

### 1. CUSTOMERS Table

**Purpose**: Stores customer information for the e-commerce platform.

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| CUSTOMER_ID | NUMBER | PK, IDENTITY | Unique customer identifier |
| FIRST_NAME | VARCHAR2(50) | NOT NULL | Customer's first name |
| LAST_NAME | VARCHAR2(50) | NOT NULL | Customer's last name |
| EMAIL | VARCHAR2(100) | UNIQUE, NOT NULL | Customer's email address |
| PHONE_NUMBER | VARCHAR2(20) | Optional | Customer's phone number |
| ADDRESS_LINE1 | VARCHAR2(100) | Optional | Street address |
| CITY | VARCHAR2(50) | Optional | City name |
| COUNTRY | VARCHAR2(50) | Optional | Country name |
| CREATED_AT | TIMESTAMP WITH TIME ZONE | DEFAULT CURRENT_TIMESTAMP | Account creation date |

**Sample Records**: 5 customers with Arabic names

---

### 2. CATEGORIES Table

**Purpose**: Defines product categories for organization and filtering.

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| CATEGORY_ID | NUMBER | PK, IDENTITY | Unique category identifier |
| CATEGORY_NAME | VARCHAR2(100) | UNIQUE, NOT NULL | Category name |
| DESCRIPTION | VARCHAR2(500) | Optional | Category description |

**Sample Categories**:
- Electronics
- Books
- Apparel
- Home & Kitchen
- Sports

---

### 3. PRODUCTS Table

**Purpose**: Stores product information including pricing and inventory.

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| PRODUCT_ID | NUMBER | PK, IDENTITY | Unique product identifier |
| PRODUCT_NAME | VARCHAR2(200) | NOT NULL | Product name |
| DESCRIPTION | CLOB | Optional | Detailed product description |
| PRICE | NUMBER(10, 2) | NOT NULL | Product price in currency units |
| CATEGORY_ID | NUMBER | FK, NOT NULL | Reference to CATEGORIES table |
| STOCK_QUANTITY | NUMBER | DEFAULT 0, NOT NULL | Current inventory level |
| IS_AVAILABLE | CHAR(1) | DEFAULT 'Y', CHECK | Availability flag (Y/N) |
| CREATED_AT | TIMESTAMP WITH TIME ZONE | DEFAULT CURRENT_TIMESTAMP | Product creation date |

**Sample Products**: 7 products across different categories

---

### 4. ORDERS Table

**Purpose**: Tracks customer orders and their status.

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| ORDER_ID | NUMBER | PK, IDENTITY | Unique order identifier |
| CUSTOMER_ID | NUMBER | FK, NOT NULL | Reference to CUSTOMERS table |
| ORDER_DATE | TIMESTAMP WITH TIME ZONE | DEFAULT CURRENT_TIMESTAMP | Order creation date |
| TOTAL_AMOUNT | NUMBER(10, 2) | NOT NULL | Total order value |
| ORDER_STATUS | VARCHAR2(20) | DEFAULT 'PENDING', CHECK | Order status |
| SHIPPING_ADDRESS | VARCHAR2(255) | Optional | Delivery address |

**Order Status Values**: PENDING, PROCESSING, SHIPPED, DELIVERED, CANCELLED

**Sample Orders**: 5 orders with different statuses

---

### 5. ORDER_ITEMS Table

**Purpose**: Junction table linking orders to products (many-to-many relationship).

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| ORDER_ITEM_ID | NUMBER | PK, IDENTITY | Unique order item identifier |
| ORDER_ID | NUMBER | FK, NOT NULL | Reference to ORDERS table |
| PRODUCT_ID | NUMBER | FK, NOT NULL | Reference to PRODUCTS table |
| QUANTITY | NUMBER | NOT NULL | Number of units ordered |
| UNIT_PRICE | NUMBER(10, 2) | NOT NULL | Price per unit at time of order |

**Unique Constraint**: (ORDER_ID, PRODUCT_ID) - Prevents duplicate products in same order

**Sample Items**: 7 order items distributed across 5 orders

---

### 6. REVIEWS Table

**Purpose**: Stores customer reviews and ratings for products.

**Columns**:

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| REVIEW_ID | NUMBER | PK, IDENTITY | Unique review identifier |
| PRODUCT_ID | NUMBER | FK, NOT NULL | Reference to PRODUCTS table |
| CUSTOMER_ID | NUMBER | FK, NOT NULL | Reference to CUSTOMERS table |
| RATING | NUMBER(1) | CHECK (1-5), NOT NULL | Star rating (1-5) |
| REVIEW_TEXT | VARCHAR2(1000) | Optional | Review comment |
| REVIEW_DATE | TIMESTAMP WITH TIME ZONE | DEFAULT CURRENT_TIMESTAMP | Review creation date |

**Sample Reviews**: 6 reviews with ratings from 3 to 5 stars

---

## Relationships and Constraints

### Primary Key Constraints

All tables use Oracle IDENTITY columns for automatic primary key generation, which is ideal for Oracle APEX applications.

### Foreign Key Relationships

1. **PRODUCTS → CATEGORIES**: Each product belongs to one category
2. **ORDERS → CUSTOMERS**: Each order belongs to one customer
3. **ORDER_ITEMS → ORDERS**: Each order item belongs to one order
4. **ORDER_ITEMS → PRODUCTS**: Each order item references one product
5. **REVIEWS → PRODUCTS**: Each review is for one product
6. **REVIEWS → CUSTOMERS**: Each review is written by one customer

### Unique Constraints

- **CUSTOMERS.EMAIL**: Ensures no duplicate email addresses
- **CATEGORIES.CATEGORY_NAME**: Ensures unique category names
- **ORDER_ITEMS (ORDER_ID, PRODUCT_ID)**: Prevents duplicate products in the same order

### Check Constraints

- **PRODUCTS.IS_AVAILABLE**: Must be 'Y' or 'N'
- **ORDERS.ORDER_STATUS**: Must be one of the valid status values
- **REVIEWS.RATING**: Must be between 1 and 5

### Indexes

Performance indexes are created on:
- ORDERS.CUSTOMER_ID (for quick customer order lookup)
- ORDER_ITEMS.PRODUCT_ID (for product-based queries)
- REVIEWS.PRODUCT_ID (for product review queries)

---

## Sample Data Overview

### Customers (5 records)

| ID | Name | Email | City |
|---|---|---|---|
| 1 | أحمد علي | ahmad.ali@example.com | الرياض |
| 2 | فاطمة محمد | fatima.mohammad@example.com | جدة |
| 3 | خالد سالم | khalid.salem@example.com | الدمام |
| 4 | نورة عبدالله | noura.abdullah@example.com | الرياض |
| 5 | يوسف حسن | yousef.hassan@example.com | جدة |

### Products (7 records)

| ID | Name | Price | Category | Stock |
|---|---|---|---|---|
| 1 | هاتف ذكي X10 | 3,500 | Electronics | 50 |
| 2 | لابتوب فائق النحافة | 5,800 | Electronics | 30 |
| 3 | كتاب فن البرمجة | 120.50 | Books | 100 |
| 4 | قميص قطني رجالي | 85 | Apparel | 200 |
| 5 | طقم أواني طهي | 450 | Home & Kitchen | 75 |
| 6 | سماعات بلوتوث رياضية | 199.99 | Electronics | 150 |
| 7 | كرة قدم جلدية | 95 | Sports | 80 |

### Orders (5 records)

| ID | Customer | Date | Amount | Status |
|---|---|---|---|---|
| 1 | أحمد علي | 10 days ago | 3,500 | DELIVERED |
| 2 | أحمد علي | 5 days ago | 120.50 | SHIPPED |
| 3 | فاطمة محمد | 15 days ago | 5,885 | DELIVERED |
| 4 | خالد سالم | 2 days ago | 649.99 | PROCESSING |
| 5 | نورة عبدالله | 1 day ago | 95 | PENDING |

---

## Complex Queries Explanation

### Query 1: Top 5 Best-Selling Products

```sql
SELECT p.PRODUCT_NAME, SUM(oi.QUANTITY) AS TOTAL_QUANTITY_SOLD
FROM PRODUCTS p
JOIN ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
GROUP BY p.PRODUCT_NAME
ORDER BY TOTAL_QUANTITY_SOLD DESC
FETCH FIRST 5 ROWS ONLY;
```

**Purpose**: Identifies the most popular products by total quantity sold.

**Business Use**: Helps identify best sellers for inventory management and marketing.

**Result**: Shows product names with their total sales quantities.

---

### Query 2: Customer Spending Analysis

```sql
SELECT c.FIRST_NAME || ' ' || c.LAST_NAME AS CUSTOMER_NAME,
       COUNT(o.ORDER_ID) AS NUMBER_OF_ORDERS,
       SUM(o.TOTAL_AMOUNT) AS TOTAL_SPENT
FROM CUSTOMERS c
JOIN ORDERS o ON c.CUSTOMER_ID = o.CUSTOMER_ID
GROUP BY c.CUSTOMER_ID, c.FIRST_NAME, c.LAST_NAME
HAVING COUNT(o.ORDER_ID) > 1
ORDER BY TOTAL_SPENT DESC;
```

**Purpose**: Identifies loyal customers with multiple orders.

**Business Use**: Helps identify VIP customers for loyalty programs and targeted marketing.

**Result**: Shows customer names, number of orders, and total spending for repeat customers.

---

### Query 3: Category Average Ratings

```sql
SELECT cat.CATEGORY_NAME, ROUND(AVG(r.RATING), 2) AS AVERAGE_RATING
FROM CATEGORIES cat
JOIN PRODUCTS p ON cat.CATEGORY_ID = p.CATEGORY_ID
JOIN REVIEWS r ON p.PRODUCT_ID = r.PRODUCT_ID
GROUP BY cat.CATEGORY_NAME
ORDER BY AVERAGE_RATING DESC;
```

**Purpose**: Calculates average product ratings by category.

**Business Use**: Identifies product categories with highest customer satisfaction.

**Result**: Shows category names with their average ratings.

---

### Query 4: Monthly Revenue Report

```sql
SELECT TO_CHAR(o.ORDER_DATE, 'YYYY-MM') AS ORDER_MONTH,
       SUM(o.TOTAL_AMOUNT) AS MONTHLY_REVENUE
FROM ORDERS o
WHERE o.ORDER_DATE >= ADD_MONTHS(TRUNC(SYSDATE, 'MM'), -5)
GROUP BY TO_CHAR(o.ORDER_DATE, 'YYYY-MM')
ORDER BY ORDER_MONTH DESC;
```

**Purpose**: Generates revenue data for the last 6 months.

**Business Use**: Financial reporting and revenue trend analysis.

**Result**: Shows monthly revenue figures for the past 6 months.

---

### Query 5: Low Stock Alert

```sql
SELECT p.PRODUCT_NAME, p.STOCK_QUANTITY, MAX(o.ORDER_DATE) AS LAST_ORDER_DATE
FROM PRODUCTS p
JOIN ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
JOIN ORDERS o ON oi.ORDER_ID = o.ORDER_ID
WHERE p.STOCK_QUANTITY < 50 AND o.ORDER_DATE >= SYSDATE - 30
GROUP BY p.PRODUCT_ID, p.PRODUCT_NAME, p.STOCK_QUANTITY
ORDER BY p.STOCK_QUANTITY ASC;
```

**Purpose**: Identifies products with low inventory that were recently ordered.

**Business Use**: Inventory management and reorder alerts.

**Result**: Shows product names, current stock, and last order date for low-stock items.

---

### Query 6: Highest Spending Customer

```sql
SELECT c.FIRST_NAME || ' ' || c.LAST_NAME AS CUSTOMER_NAME,
       o.ORDER_ID, o.TOTAL_AMOUNT
FROM ORDERS o
JOIN CUSTOMERS c ON o.CUSTOMER_ID = c.CUSTOMER_ID
ORDER BY o.TOTAL_AMOUNT DESC
FETCH FIRST 1 ROW ONLY;
```

**Purpose**: Finds the customer with the largest single order.

**Business Use**: Identifies high-value transactions for analysis.

**Result**: Shows the customer name, order ID, and amount of the largest order.

---

### Query 7: Unordered Products

```sql
SELECT p.PRODUCT_NAME
FROM PRODUCTS p
LEFT JOIN ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
WHERE oi.PRODUCT_ID IS NULL;
```

**Purpose**: Lists products that have never been ordered.

**Business Use**: Identifies slow-moving inventory for promotional activities.

**Result**: Shows product names that have no sales history.

---

## Implementation Guide

### Step 1: Connect to Oracle Database

Use SQL*Plus or any Oracle client to connect to your database:

```bash
sqlplus username/password@database
```

### Step 2: Execute DDL Script

Create the schema:

```sql
@ecommerce_ddl.sql
```

This will create all tables, indexes, views, and functions.

### Step 3: Execute DML Script

Insert sample data:

```sql
@ecommerce_dml.sql
```

### Step 4: Verify Installation

Run a simple query to verify the data:

```sql
SELECT COUNT(*) FROM CUSTOMERS;
SELECT COUNT(*) FROM PRODUCTS;
SELECT COUNT(*) FROM ORDERS;
```

### Step 5: Run Complex Queries

Execute the query file:

```sql
@ecommerce_complex_queries.sql
```

### Step 6: Create Oracle APEX Application

1. Log in to Oracle APEX
2. Create a new application
3. Create forms and reports based on the tables
4. Use the provided queries for dashboards

---

## Performance Considerations

### Indexes

The schema includes indexes on foreign key columns for faster joins:

- **ORDERS_CUSTOMER_IDX**: Speeds up customer order lookups
- **ORDER_ITEMS_PRODUCT_IDX**: Speeds up product-based queries
- **REVIEWS_PRODUCT_IDX**: Speeds up product review queries

### Partitioning (Optional)

For large datasets, consider partitioning:

- **ORDERS**: Partition by ORDER_DATE for time-based queries
- **ORDER_ITEMS**: Partition by ORDER_ID for order-based analysis

### Materialized Views (Optional)

For frequently used complex queries, consider creating materialized views:

```sql
CREATE MATERIALIZED VIEW MV_MONTHLY_REVENUE AS
SELECT TO_CHAR(o.ORDER_DATE, 'YYYY-MM') AS ORDER_MONTH,
       SUM(o.TOTAL_AMOUNT) AS MONTHLY_REVENUE
FROM ORDERS o
GROUP BY TO_CHAR(o.ORDER_DATE, 'YYYY-MM');
```

---

## Security Considerations

### User Privileges

Create separate users for different roles:

```sql
CREATE USER apex_app IDENTIFIED BY password;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO apex_app;
```

### Row-Level Security (Optional)

Implement RLS for multi-tenant scenarios:

```sql
ALTER TABLE ORDERS ADD TENANT_ID NUMBER;
CREATE POLICY customer_policy ON ORDERS
  USING (TENANT_ID = SYS_CONTEXT('USERENV', 'TENANT_ID'));
```

---

## Troubleshooting

### Common Issues

1. **Foreign Key Constraint Violation**: Ensure parent records exist before inserting child records
2. **Duplicate Key Error**: Check unique constraints on EMAIL and CATEGORY_NAME
3. **Check Constraint Violation**: Verify ORDER_STATUS and RATING values are valid

### Useful Diagnostic Queries

```sql
-- View all tables
SELECT TABLE_NAME FROM USER_TABLES;

-- View table structure
DESC CUSTOMERS;

-- View constraints
SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE FROM USER_CONSTRAINTS WHERE TABLE_NAME = 'CUSTOMERS';

-- View indexes
SELECT INDEX_NAME FROM USER_INDEXES WHERE TABLE_NAME = 'ORDERS';
```

---

## Conclusion

This e-commerce database schema provides a solid foundation for building Oracle APEX applications. It includes all essential components for managing customers, products, orders, and reviews. The schema is scalable, performant, and follows database design best practices.
