DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS department_managers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_reader;
DROP USER IF EXISTS migration_writer;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_managers (
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    employee_id BIGINT REFERENCES employees(employee_id) ON DELETE CASCADE,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (department_id, employee_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INTEGER REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type VARCHAR(50) NOT NULL DEFAULT 'Shipping',
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    billing_address_id BIGINT REFERENCES customer_addresses(address_id),
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    tracking_number VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    old_values JSON,
    new_values JSON,
    log_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE suppliers RENAME COLUMN contact_phone TO primary_phone;

GRANT USAGE ON SCHEMA public TO migration_reader, migration_writer, migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_writer, migration_admin;

INSERT INTO departments (department_name, budget) VALUES
('Corporate Administration', 1500000.00),
('Research and Development', 5000000.00),
('Customer Support Services', 850000.00),
('Logistics and Supply Chain', 1200000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, is_active)
SELECT 'Alice', 'Vance', 'alice.vance@enterprise.com', '+1-555-0101', '2020-03-15', 'Chief Executive Officer', 245000.00, department_id, TRUE
FROM departments WHERE department_name = 'Corporate Administration';

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, is_active)
SELECT 'Robert', 'Miller', 'robert.miller@enterprise.com', '+1-555-0102', '2021-06-01', 'Lead Research Scientist', 145000.00, department_id, TRUE
FROM departments WHERE department_name = 'Research and Development';

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, is_active)
SELECT 'Elena', 'Petrova', 'elena.petrova@enterprise.com', '+1-555-0103', '2022-01-10', 'Support Director', 95000.00, department_id, TRUE
FROM departments WHERE department_name = 'Customer Support Services';

INSERT INTO department_managers (department_id, employee_id, assigned_date, is_primary)
SELECT d.department_id, e.employee_id, '2020-03-15', TRUE
FROM departments d JOIN employees e ON d.department_id = e.department_id
WHERE d.department_name = 'Corporate Administration';

INSERT INTO department_managers (department_id, employee_id, assigned_date, is_primary)
SELECT d.department_id, e.employee_id, '2021-06-01', TRUE
FROM departments d JOIN employees e ON d.department_id = e.department_id
WHERE d.department_name = 'Research and Development';

INSERT INTO suppliers (company_name, contact_name, contact_email, primary_phone, address_line1, city, state_province, postal_code, country) VALUES
('Silicon Semiconductor Corp', 'Marcus Aurelius', 'marcus@siliconsemiconductor.com', '+1-408-555-1212', '100 Silicon Way', 'San Jose', 'CA', '95110', 'United States'),
('Oceanic Shipping Ltd', 'Naomi Nagata', 'naomi@oceanicshipping.com', '+1-206-555-9876', 'Pier 45', 'Seattle', 'WA', '98101', 'United States'),
('Global Logistics AG', 'Hans Richter', 'hans.richter@globallogistics.de', '+49-69-98765432', 'Industriestrasse 12', 'Frankfurt', 'Hessen', '60311', 'Germany');

INSERT INTO categories (category_name, description) VALUES
('Hardware', 'Physical computer components and machinery'),
('Peripherals', 'External input and output devices connected to systems'),
('Office Supplies', 'General stationaries and furniture products');

INSERT INTO categories (category_name, description, parent_category_id)
SELECT 'Processors', 'Central processing units for computing systems', category_id
FROM categories WHERE category_name = 'Hardware';

INSERT INTO categories (category_name, description, parent_category_id)
SELECT 'Monitors', 'High definition display outputs', category_id
FROM categories WHERE category_name = 'Peripherals';

INSERT INTO products (sku, product_name, description, category_id, supplier_id, unit_price, quantity_in_stock, reorder_level, weight_kg)
SELECT
    'CPU-OCT-2026' AS sku,
    'OctaCore 5.0GHz Processor' AS product_name,
    'Next-gen processor with advanced machine learning accelerators' AS description,
    c.category_id,
    s.supplier_id,
    499.99 AS unit_price,
    500 AS quantity_in_stock,
    50 AS reorder_level,
    0.12 AS weight_kg
FROM categories c, suppliers s
WHERE c.category_name = 'Processors' AND s.company_name = 'Silicon Semiconductor Corp';

INSERT INTO products (sku, product_name, description, category_id, supplier_id, unit_price, quantity_in_stock, reorder_level, weight_kg)
SELECT
    'MON-4K-32' AS sku,
    'UltraSharp 32-inch 4K Monitor' AS product_name,
    'IPS display with unmatched color accuracy and HDR support' AS description,
    c.category_id,
    s.supplier_id,
    649.50 AS unit_price,
    120 AS quantity_in_stock,
    15 AS reorder_level,
    8.45 AS weight_kg
FROM categories c, suppliers s
WHERE c.category_name = 'Monitors' AND s.company_name = 'Oceanic Shipping Ltd';

INSERT INTO customers (first_name, middle_name, last_name, email, password_hash, phone, date_of_birth, is_verified) VALUES
('Jonathan', 'David', 'Archer', 'jonathan.archer@starfleet.org', 'argon2id$v=19$m=65536,t=3,p=4$hashedpwd1', '+1-415-555-2151', '2112-11-12', TRUE),
('T''Pol', NULL, 'Vulcan', 'tpol@vulcan.science', 'argon2id$v=19$m=65536,t=3,p=4$hashedpwd2', '+1-415-555-2152', '2088-04-05', TRUE);

INSERT INTO customer_addresses (customer_id, address_type, address_line1, city, state_province, postal_code, country, is_default)
SELECT customer_id, 'Shipping', 'Starfleet Command HQ, Presidio', 'San Francisco', 'CA', '94129', 'United States', TRUE
FROM customers WHERE email = 'jonathan.archer@starfleet.org';

INSERT INTO customer_addresses (customer_id, address_type, address_line1, city, state_province, postal_code, country, is_default)
SELECT customer_id, 'Billing', 'Starfleet Command HQ, Presidio', 'San Francisco', 'CA', '94129', 'United States', TRUE
FROM customers WHERE email = 'tpol@vulcan.science';

INSERT INTO orders (customer_id, order_date, shipping_address_id, billing_address_id, total_amount, tax_amount, shipping_cost, order_status, tracking_number, promo_code)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '2 days' AS order_date,
    addr.address_id AS shipping_address_id,
    addr.address_id AS billing_address_id,
    1649.48 AS total_amount,
    130.00 AS tax_amount,
    20.00 AS shipping_cost,
    'Processing' AS order_status,
    'TRK-VULCAN-4567' AS tracking_number,
    'EXPEDITE2150' AS promo_code
FROM customers c
JOIN customer_addresses addr ON c.customer_id = addr.customer_id
WHERE c.email = 'tpol@vulcan.science' AND addr.address_type = 'Billing';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    2 AS quantity,
    p.unit_price,
    50.00 AS discount_amount,
    (2 * p.unit_price) - 50.00 AS total_price
FROM orders o
CROSS JOIN products p
WHERE o.tracking_number = 'TRK-VULCAN-4567' AND p.sku = 'MON-4K-32';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    1 AS quantity,
    p.unit_price,
    0.00 AS discount_amount,
    p.unit_price AS total_price
FROM orders o
CROSS JOIN products p
WHERE o.tracking_number = 'TRK-VULCAN-4567' AND p.sku = 'CPU-OCT-2026';

INSERT INTO audit_logs (table_name, action_performed, old_values, new_values)
VALUES (
    'products',
    'INSERT',
    NULL,
    '{"sku": "CPU-OCT-2026", "product_name": "OctaCore 5.0GHz Processor", "unit_price": 499.99}'::json
);