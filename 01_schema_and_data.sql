-- ============================================================
-- Week 3 - Module 03: Business Data Analysis Using SQL (MySQL)
-- File: 01_schema_and_data.sql
-- Purpose: Create database, relational tables, and insert sample data
-- ============================================================

CREATE DATABASE IF NOT EXISTS retail_business_db;
USE retail_business_db;

-- Drop existing tables in dependency order for clean re-runs
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    segment VARCHAR(40) NOT NULL,
    signup_date DATE NOT NULL
);

-- 2. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

-- 3. Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert Sample Customers (12 customers across 5 cities and 3 segments)
INSERT INTO customers (customer_id, customer_name, city, segment, signup_date) VALUES
(1,  'Aarav Sharma',    'Chennai',   'Consumer',   '2025-01-12'),
(2,  'Priya Nair',      'Bengaluru', 'Corporate',  '2025-02-05'),
(3,  'Rohan Verma',     'Mumbai',    'Consumer',   '2025-02-19'),
(4,  'Ananya Iyer',     'Chennai',   'Home Office','2025-03-08'),
(5,  'Karthik Raj',     'Hyderabad', 'Corporate',  '2025-03-22'),
(6,  'Sneha Patel',     'Mumbai',    'Consumer',   '2025-04-11'),
(7,  'Vikram Singh',    'Delhi',     'Home Office','2025-05-03'),
(8,  'Meera Krishnan',  'Bengaluru', 'Corporate',  '2025-05-27'),
(9,  'Arjun Menon',     'Hyderabad', 'Consumer',   '2025-06-15'),
(10, 'Divya Reddy',     'Chennai',   'Corporate',  '2025-07-02'),
(11, 'Nikhil Gupta',    'Delhi',     'Consumer',   '2025-08-18'),
(12, 'Kavya Rao',       'Bengaluru', 'Home Office','2025-09-10');

-- Insert Sample Products (10 products across 3 categories)
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Wireless Mouse',         'Electronics', 25.00),
(102, 'Mechanical Keyboard',    'Electronics', 75.00),
(103, 'USB-C Hub',              'Electronics', 45.00),
(104, '27-inch Monitor',        'Electronics', 260.00),
(105, 'Ergonomic Office Chair', 'Furniture',   190.00),
(106, 'Standing Desk',          'Furniture',   350.00),
(107, 'LED Desk Lamp',          'Furniture',   35.00),
(108, 'A4 Notebook Pack',       'Stationery',  12.00),
(109, 'Gel Pen Set',            'Stationery',  8.00),
(110, 'Whiteboard Marker Kit',  'Stationery',  15.00);

-- Insert Sample Orders (30 orders spanning Jan–Jun 2026)
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, status) VALUES
(1001, 1,  104, '2026-01-08', 1, 'Completed'),
(1002, 2,  106, '2026-01-14', 2, 'Completed'),
(1003, 3,  101, '2026-01-21', 3, 'Completed'),
(1004, 4,  108, '2026-01-28', 5, 'Completed'),
(1005, 5,  105, '2026-02-04', 2, 'Completed'),
(1006, 6,  102, '2026-02-11', 1, 'Completed'),
(1007, 7,  103, '2026-02-17', 2, 'Cancelled'),
(1008, 8,  104, '2026-02-23', 2, 'Completed'),
(1009, 9,  109, '2026-03-03', 4, 'Completed'),
(1010, 10, 106, '2026-03-09', 1, 'Completed'),
(1011, 1,  102, '2026-03-16', 1, 'Completed'),
(1012, 2,  105, '2026-03-24', 3, 'Completed'),
(1013, 3,  107, '2026-04-02', 2, 'Completed'),
(1014, 4,  103, '2026-04-09', 2, 'Completed'),
(1015, 5,  104, '2026-04-15', 1, 'Completed'),
(1016, 6,  108, '2026-04-21', 6, 'Returned'),
(1017, 7,  105, '2026-04-28', 1, 'Completed'),
(1018, 8,  102, '2026-05-05', 2, 'Completed'),
(1019, 9,  101, '2026-05-12', 4, 'Completed'),
(1020, 10, 104, '2026-05-18', 2, 'Completed'),
(1021, 1,  107, '2026-05-25', 1, 'Completed'),
(1022, 2,  103, '2026-05-30', 3, 'Completed'),
(1023, 3,  105, '2026-06-04', 1, 'Cancelled'),
(1024, 4,  101, '2026-06-09', 2, 'Completed'),
(1025, 5,  106, '2026-06-14', 1, 'Completed'),
(1026, 6,  104, '2026-06-19', 1, 'Completed'),
(1027, 8,  110, '2026-06-22', 3, 'Completed'),
(1028, 10, 105, '2026-06-26', 2, 'Completed'),
(1029, 9,  102, '2026-06-28', 1, 'Completed'),
(1030, 11, 108, '2026-06-30', 4, 'Completed');