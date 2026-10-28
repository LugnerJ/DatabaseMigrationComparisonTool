DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_analyst;
DROP ROLE IF EXISTS migration_admin;

CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center VARCHAR(50) NOT NULL UNIQUE,
    manager_identifier VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INT REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT DEFAULT 3,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    phone VARCHAR(24),
    email VARCHAR(100),
    address TEXT,
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    web_page TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventories (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location VARCHAR(100) NOT NULL,
    bin_number VARCHAR(20),
    quantity INT NOT NULL DEFAULT 0,
    last_counted TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(24),
    address TEXT,
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via_provider VARCHAR(100),
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address TEXT,
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    tracking_number VARCHAR(100) UNIQUE,
    carrier VARCHAR(50) NOT NULL,
    shipment_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE shipments ADD COLUMN shipping_notes TEXT;
ALTER TABLE orders ADD COLUMN internal_comments TEXT DEFAULT 'None';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);

INSERT INTO departments (department_name, budget, cost_center, manager_identifier) VALUES
('Executive', 1000000.00, 'CC-100', 'EXEC-001'),
('Sales', 500000.00, 'CC-200', 'SALE-001'),
('Purchasing', 300000.00, 'CC-300', 'PURC-001'),
('Logistics', 400000.00, 'CC-400', 'LOGI-001'),
('IT Support', 250000.00, 'CC-500', 'ITS-001');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id, performance_score) VALUES
('Alice', 'Smith', 'alice.smith@company.com', '555-0100', '2020-01-15', 'CEO', 150000.00, 1, NULL, 5);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id, performance_score) VALUES
('Bob', 'Jones', 'bob.jones@company.com', '555-0101', '2021-03-10', 'Sales Manager', 85000.00, 2, 1, 4),
('Charlie', 'Brown', 'charlie.brown@company.com', '555-0102', '2022-06-01', 'Purchasing Agent', 60000.00, 3, 1, 3),
('Diana', 'Prince', 'diana.prince@company.com', '555-0103', '2022-08-15', 'Logistics Coordinator', 65000.00, 4, 1, 4);

INSERT INTO suppliers (company_name, contact_name, contact_title, phone, email, address, city, region, postal_code, country, web_page) VALUES
('Global Tech Corp', 'John Doe', 'Sales Rep', '123-456-7890', 'john@globaltech.com', '123 Tech Way', 'San Francisco', 'CA', '94105', 'USA', 'http://globaltech.com'),
('Acme Logistics', 'Jane Shady', 'Account Manager', '987-654-3210', 'jane@acme.com', '789 Industrial Pkwy', 'Chicago', 'IL', '60601', 'USA', 'http://acmelogistics.com'),
('Paper & Co', 'Michael Scott', 'Regional Manager', '570-555-0123', 'mscott@dundermifflin.com', '1725 Slough Avenue', 'Scranton', 'PA', '18501', 'USA', 'http://dundermifflin.com');

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Devices and gadgets', NULL),
('Office Supplies', 'Paper, pens, and desk organization', NULL);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Laptops', 'Portable personal computers', 1),
('Smartphones', 'Mobile cellular devices', 1),
('Paper Products', 'Printing and writing paper', 2);

INSERT INTO products (product_name, sku, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, discontinued) VALUES
('ThinkPad X1 Carbon', 'SKU-TPX1C', 1, 3, '1 unit', 1299.99, 50, 10, 5, FALSE),
('iPhone 15 Pro', 'SKU-IP15P', 1, 4, '1 unit', 999.00, 100, 20, 15, FALSE),
('A4 Copy Paper', 'SKU-A4CP', 3, 5, 'Box of 5 reams', 29.99, 500, 100, 50, FALSE);

INSERT INTO inventories (product_id, warehouse_location, bin_number, quantity, last_counted) VALUES
(1, 'Warehouse A', 'A-101', 50, CURRENT_TIMESTAMP),
(2, 'Warehouse A', 'A-102', 100, CURRENT_TIMESTAMP),
(3, 'Warehouse B', 'B-201', 500, CURRENT_TIMESTAMP);

INSERT INTO customers (company_name, contact_name, contact_title, email, phone, address, city, region, postal_code, country, account_balance) VALUES
('Wayne Enterprises', 'Bruce Wayne', 'CEO', 'bruce@waynecorp.com', '555-0199', '1007 Mountain Drive', 'Gotham', 'NJ', '07001', 'USA', 15000.00),
('Stark Industries', 'Pepper Potts', 'CEO', 'pepper@stark.com', '555-3000', '10880 Wilshire Blvd', 'Los Angeles', 'CA', '90024', 'USA', 25000.00);

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, ship_via_provider, freight_cost, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, order_status) VALUES
(1, 2, CURRENT_TIMESTAMP + INTERVAL '7 days', CURRENT_TIMESTAMP + INTERVAL '1 day', 'FedEx', 45.50, 'Wayne Enterprises', '1007 Mountain Drive', 'Gotham', 'NJ', '07001', 'USA', 'Shipped'),
(2, 2, CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'UPS', 120.00, 'Stark Industries', '10880 Wilshire Blvd', 'Los Angeles', 'CA', '90024', 'USA', 'Processing');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 1299.99, 5, 0.10),
(1, 3, 29.99, 10, 0.00),
(2, 2, 999.00, 20, 0.05);

INSERT INTO shipments (order_id, tracking_number, carrier, shipment_status, estimated_delivery, actual_delivery) VALUES
(1, 'TRK123456789', 'FedEx', 'In Transit', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL);

WITH dept_performance AS (
    SELECT
        department_id,
        AVG(performance_score) AS avg_score
    FROM employees
    GROUP BY department_id
)
UPDATE departments d
SET budget = d.budget * (1.0 + (dp.avg_score * 0.02))
FROM dept_performance dp
WHERE d.department_id = dp.department_id;

WITH customer_shipments AS (
    SELECT
        o.customer_id,
        SUM(oi.unit_price * oi.quantity * (1.0 - oi.discount)) AS total_spent
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Shipped'
    GROUP BY o.customer_id
)
UPDATE customers c
SET account_balance = c.account_balance - cs.total_spent
FROM customer_shipments cs
WHERE c.customer_id = cs.customer_id;

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values)
SELECT
    'products'::varchar,
    'INITIALIZE'::varchar,
    p.product_id,
    'None'::text,
    'SKU: ' || p.sku || ' | Name: ' || p.product_name || ' | Initial Stock: ' || p.units_in_stock::text || ' | Category: ' || c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;

REVOKE ALL PRIVILEGES ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_analyst;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;