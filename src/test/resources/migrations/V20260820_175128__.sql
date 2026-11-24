-- PostgreSQL 16 Migration Script
-- Objective: Database schema initialization, complex data modifications, user management, and fine-grained access control.

-- 1. CLEANUP EXISTING ENTITIES
-- Dropping existing tables in reverse dependency order to ensure clean execution.
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS shipping_methods;

-- Dropping existing test users to prevent duplicate entity conflicts.
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_writer;
DROP USER IF EXISTS migration_supervisor;

-- 2. SCHEMA DEFINITION & CREATION

-- Department Master Table
CREATE TABLE departments (
    dept_id INT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (dept_id),
    CONSTRAINT chk_dept_budget CHECK (budget > 0.00),
    CONSTRAINT chk_dept_name_length CHECK (char_length(dept_name) >= 3)
);

-- Employee Master Table
CREATE TABLE employees (
    emp_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INT NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    email VARCHAR(100),
    CONSTRAINT pk_employees PRIMARY KEY (emp_id),
    CONSTRAINT fk_employees_departments FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE CASCADE,
    CONSTRAINT chk_employee_salary CHECK (salary >= 30000.00),
    CONSTRAINT chk_employee_email CHECK (email LIKE '%@%.%')
);

-- Supplier Information Table
CREATE TABLE suppliers (
    supplier_id INT NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id),
    CONSTRAINT chk_supplier_phone CHECK (phone IS NOT NULL AND char_length(phone) >= 7)
);

-- Product Catalog Table
CREATE TABLE products (
    product_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT fk_products_suppliers FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    CONSTRAINT chk_product_price CHECK (unit_price > 0.00),
    CONSTRAINT chk_product_stock CHECK (units_in_stock >= 0)
);

-- Customer Demographics Table
CREATE TABLE customers (
    customer_id INT NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT chk_customer_email CHECK (email LIKE '%@%.%')
);

-- Shipping Carriers and Methods
CREATE TABLE shipping_methods (
    method_id INT NOT NULL,
    method_name VARCHAR(50) NOT NULL,
    base_cost NUMERIC(10, 2) NOT NULL,
    cost_per_kg NUMERIC(10, 2) NOT NULL,
    CONSTRAINT pk_shipping_methods PRIMARY KEY (method_id),
    CONSTRAINT chk_base_cost CHECK (base_cost >= 0.00),
    CONSTRAINT chk_kg_cost CHECK (cost_per_kg >= 0.00)
);

-- Customer Orders Header Table
CREATE TABLE orders (
    order_id INT NOT NULL,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    method_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_address TEXT,
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_employees FOREIGN KEY (employee_id) REFERENCES employees(emp_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_shipping FOREIGN KEY (method_id) REFERENCES shipping_methods(method_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_dates CHECK (shipped_date IS NULL OR shipped_date >= order_date),
    CONSTRAINT chk_freight_cost CHECK (freight_cost >= 0.00)
);

-- Order Transaction Line Items
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT pk_order_items PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_items_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_items_discount CHECK (discount >= 0.00 AND discount <= 1.00)
);

-- Comprehensive Audit and Log System Table
CREATE TABLE audit_logs (
    log_id INT NOT NULL,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    CONSTRAINT pk_audit_logs PRIMARY KEY (log_id)
);

-- 3. DATA POPULATION & SEEDING

-- Populating Departments
INSERT INTO departments (dept_id, dept_name, budget) VALUES 
(1, 'Executive', 1500000.00),
(2, 'Human Resources', 350000.00),
(3, 'Engineering', 5000000.00),
(4, 'Sales and Marketing', 2500000.00),
(5, 'Quality Assurance', 800000.00);

-- Populating Employees
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, hire_date, email) VALUES
(101, 'Alice', 'Smith', 1, 180000.00, '2015-01-15', 'alice.smith@enterprise.com'),
(102, 'Bob', 'Jones', 3, 120000.00, '2018-06-01', 'bob.jones@enterprise.com'),
(103, 'Charlie', 'Brown', 3, 115000.00, '2019-03-12', 'charlie.brown@enterprise.com'),
(104, 'Diana', 'Prince', 4, 95000.00, '2020-07-22', 'diana.prince@enterprise.com'),
(105, 'Evan', 'Wright', 5, 85000.00, '2021-11-05', 'evan.wright@enterprise.com'),
(106, 'Fiona', 'Gallagher', 2, 75000.00, '2017-02-14', 'fiona.gallagher@enterprise.com');

-- Populating Suppliers
INSERT INTO suppliers (supplier_id, company_name, contact_name, phone, address) VALUES
(1, 'Global Tech Corp', 'John Doe', '555-0192', '123 Tech Way, Silicon Valley, CA'),
(2, 'Acme Industrial Solutions', 'Jane Miller', '555-0143', '456 Industry Rd, Chicago, IL'),
(3, 'Apex Logistics & Goods', 'Robert Lee', '555-0187', '789 Trade Blvd, Seattle, WA');

-- Populating Products
INSERT INTO products (product_id, product_name, supplier_id, unit_price, units_in_stock) VALUES
(201, 'Enterprise Server Rack', 1, 1200.00, 45),
(202, 'High-Performance Switch', 1, 450.00, 120),
(203, 'Industrial Power Generator', 2, 8500.00, 5),
(204, 'Heavy Duty Steel Cables', 2, 120.00, 300),
(205, 'Eco-friendly Packaging Box', 3, 2.50, 15000),
(206, 'Ergonomic Desk Chair', 3, 180.00, 250);

-- Populating Customers
INSERT INTO customers (customer_id, company_name, contact_name, email, phone) VALUES
(301, 'Alpha Corp', 'Bruce Wayne', 'bruce@alphacorp.com', '555-1111'),
(302, 'Beta Industries', 'Clark Kent', 'clark@betaindustries.com', '555-2222'),
(303, 'Gamma LLC', 'Tony Stark', 'tony@gammallc.com', '555-3333');

-- Populating Shipping Methods
INSERT INTO shipping_methods (method_id, method_name, base_cost, cost_per_kg) VALUES
(1, 'Standard Ground', 10.00, 1.50),
(2, 'Expedited Air', 35.00, 4.50),
(3, 'Overnight Express', 75.00, 8.00);

-- Populating Orders
INSERT INTO orders (order_id, customer_id, employee_id, method_id, order_date, shipped_date, ship_address, freight_cost) VALUES
(401, 301, 104, 1, '2023-10-01 10:00:00', '2023-10-03 14:30:00', '100 Wayne Manor, Gotham', 150.00),
(402, 302, 104, 2, '2023-10-05 11:15:00', '2023-10-06 09:00:00', '345 Metropolis Lane, Metropolis', 75.50),
(403, 303, 104, 3, '2023-10-10 16:45:00', NULL, '10880 Malibu Point, Malibu', 450.00);

-- Populating Order Line Items
INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(401, 201, 1200.00, 2, 0.05),
(401, 202, 450.00, 5, 0.00),
(402, 206, 180.00, 10, 0.10),
(403, 203, 8500.00, 1, 0.00),
(403, 204, 120.00, 50, 0.15);

-- Seeding Audit Logs
INSERT INTO audit_logs (log_id, table_name, action_type, details) VALUES
(1, 'departments', 'INSERT', 'Seeded initial departments into database'),
(2, 'employees', 'INSERT', 'Seeded core employees for executive, engineering, and HR roles'),
(3, 'suppliers', 'INSERT', 'Seeded primary equipment and service vendors'),
(4, 'products', 'INSERT', 'Seeded catalog items from primary suppliers'),
(5, 'customers', 'INSERT', 'Seeded initial corporate client records'),
(6, 'shipping_methods', 'INSERT', 'Seeded standard carrier shipping metrics');

-- 4. COMPLEX DATA UPDATES & TRANSFORMS

-- Update Employee Email addresses according to department budget rankings
UPDATE employees
SET email = lower(first_name) || '.' || lower(last_name) || '@enterprise-hub.com'
WHERE dept_id IN (
    SELECT dept_id 
    FROM departments 
    WHERE budget > 1000000.00
);

-- Adjust Product pricing and discontinued flags using logical CASE states
UPDATE products
SET unit_price = CASE 
    WHEN units_in_stock < 10 THEN unit_price * 1.15
    WHEN units_in_stock >= 10 AND units_in_stock < 100 THEN unit_price * 1.05
    ELSE unit_price * 0.95
END,
is_discontinued = CASE 
    WHEN units_in_stock = 0 THEN TRUE 
    ELSE FALSE 
END;

-- Evaluate Employee salaries based on tenure and department budgets
UPDATE employees
SET salary = salary * (1 + (
    SELECT CASE 
        WHEN d.dept_name = 'Engineering' THEN 0.12
        WHEN d.dept_name = 'Executive' THEN 0.08
        WHEN d.dept_name = 'Sales and Marketing' THEN 0.10
        ELSE 0.05
    END 
    FROM departments d 
    WHERE d.dept_id = employees.dept_id
))
WHERE hire_date < '2022-01-01';

-- Update freight costs for orders which contain expensive items
UPDATE orders
SET freight_cost = freight_cost * 1.10
WHERE order_id IN (
    SELECT o.order_id 
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id
    HAVING sum(oi.unit_price * oi.quantity) > 1000.00
);

-- Generate dynamically populated transaction system logs
INSERT INTO audit_logs (log_id, table_name, action_type, details)
SELECT 
    100 + o.order_id, 
    'orders', 
    'UPGRADE', 
    'Order ' || o.order_id || ' for customer ' || c.company_name || ' was processed by ' || e.first_name || ' ' || e.last_name || ' with freight cost of ' || o.freight_cost
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.emp_id;

-- 5. SCHEMA EVOLUTION (ALTER TABLES AS AUTO-COMMIT TRANSACTIONS)
-- Add nullable informational columns to existing schemas without introducing invalid constraints.
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN sku VARCHAR(50);

-- Populate new SKU column with generated values to maintain relational integrity
UPDATE products
SET sku = upper(substring(product_name from 1 for 3)) || '-' || product_id || '-' || supplier_id;

-- 6. SECURITY MANAGEMENT: USERS, ROLES & PRIVILEGES

-- Create Database Users with Explicit and Secure Passwords
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_supervisor WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Revoke all default public permissions to secure the schema objects
REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE suppliers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE shipping_methods FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

-- Assign Selective Read-Only Permissions
GRANT SELECT ON TABLE departments TO migration_readonly;
GRANT SELECT ON TABLE employees TO migration_readonly;
GRANT SELECT ON TABLE suppliers TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE shipping_methods TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

-- Assign Selective Writer Permissions
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_methods TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_writer;

-- Assign Elevated Supervisor Permissions
GRANT ALL PRIVILEGES ON TABLE departments TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE suppliers TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE products TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE shipping_methods TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_supervisor;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_supervisor;