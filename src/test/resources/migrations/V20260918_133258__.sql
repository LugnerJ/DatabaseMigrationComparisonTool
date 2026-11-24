DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100) DEFAULT 'New York',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) CHECK (salary >= 0.00),
    performance_score INTEGER DEFAULT 3,
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid_col UUID DEFAULT gen_random_uuid(),
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    credit_limit NUMERIC(15, 2) DEFAULT 1000.00,
    customer_tier VARCHAR(20) DEFAULT 'STANDARD',
    is_preferred BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    registration_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    unit_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address_line1 VARCHAR(250) NOT NULL,
    shipping_address_line2 VARCHAR(250),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL DEFAULT 'USA',
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percent NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json
);

INSERT INTO departments (department_code, department_name, location_city, is_active, metadata) 
VALUES 
('ENG-01', 'Software Engineering', 'San Francisco', TRUE, '{"floor": 4, "budget": 500000}'::json),
('SAL-01', 'Global Sales', 'New York', TRUE, '{"floor": 2, "budget": 300000}'::json),
('HR-01', 'Human Resources', 'Chicago', TRUE, '{"floor": 1, "budget": 150000}'::json),
('MKT-01', 'Digital Marketing', 'Austin', TRUE, '{"floor": 3, "budget": 200000}'::json);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score, is_manager)
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '2021-03-15', 125000.00, 5, TRUE),
(1, 'Bob', 'Jones', 'bob.jones@example.com', '2022-06-01', 95000.00, 4, FALSE),
(2, 'Charlie', 'Brown', 'charlie.brown@example.com', '2020-01-10', 110000.00, 4, TRUE),
(3, 'Diana', 'Prince', 'diana.prince@example.com', '2019-11-20', 85000.00, 3, TRUE),
(4, 'Evan', 'Wright', 'evan.wright@example.com', '2023-02-14', 75000.00, 3, FALSE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, credit_limit, customer_tier, is_preferred, birth_date, notes)
VALUES 
('Acme Corp', 'John', 'Doe', 'jdoe@acme.com', '555-0100', 15000.00, 'GOLD', TRUE, '1980-05-12', 'Key enterprise account with multiple subsidiaries.'),
('Globex Corporation', 'Jane', 'Smith', 'jsmith@globex.com', '555-0200', 25000.00, 'PLATINUM', TRUE, '1975-09-23', 'Global partner utilizing high-volume procurement.'),
('Initech LLC', 'Peter', 'Gibbons', 'pgibbons@initech.com', '555-0300', 5000.00, 'STANDARD', FALSE, '1985-02-14', 'Standard customer, slow payer history.'),
('Umbrella Corp', 'Albert', 'Wesker', 'awesker@umbrella.com', '555-0400', 50000.00, 'DIAMOND', TRUE, '1970-12-01', 'High-end pharmaceutical supply chain.');

INSERT INTO categories (parent_category_id, category_name, description, display_order)
VALUES 
(NULL, 'Electronics', 'Electronic devices, components, and gadgets', 1),
(NULL, 'Office Supplies', 'Paper, pens, desks, and general office utilities', 2),
(1, 'Computers & Laptops', 'Desktop systems, notebooks, and workstations', 1),
(1, 'Mobile Devices', 'Smartphones, tablets, and wearable tech', 2),
(2, 'Writing Instruments', 'Pens, pencils, markers, and highlighters', 1);

INSERT INTO products (category_id, sku, product_name, unit_price, unit_cost, units_in_stock, reorder_level, weight_grams, dimensions)
VALUES 
(3, 'PROD-COMP-001', 'UltraBook Pro 15', 1299.99, 850.00, 45, 10, 1500.00, '35x24x2 cm'),
(3, 'PROD-COMP-002', 'Desktop Workstation X', 2199.99, 1450.00, 15, 5, 12000.00, '50x40x20 cm'),
(4, 'PROD-MOB-001', 'SmartPhone Alpha 5G', 899.99, 500.00, 120, 25, 180.00, '15x7x0.8 cm'),
(5, 'PROD-OFF-001', 'Executive Ballpoint Pen', 24.99, 5.00, 500, 100, 25.00, '14x1x1 cm'),
(5, 'PROD-OFF-002', 'Recycled Copy Paper Ream', 7.99, 3.50, 1000, 200, 2500.00, '30x21x5 cm');

INSERT INTO orders (customer_id, employee_id, order_number, shipped_date, order_status, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, freight_charge, discount_amount, tax_amount, total_amount)
VALUES 
(1, 2, 'ORD-2023-001', '2023-10-15 14:30:00+00', 'SHIPPED', '123 Industrial Way', 'San Jose', 'CA', '95101', 'USA', 45.00, 10.00, 95.00, 1434.98),
(2, 3, 'ORD-2023-002', '2023-10-18 09:15:00+00', 'DELIVERED', '456 Corporate Blvd', 'Seattle', 'WA', '98101', 'USA', 120.00, 50.00, 180.00, 2449.98),
(3, 2, 'ORD-2023-003', NULL, 'PROCESSING', '789 Office Park', 'Austin', 'TX', '78701', 'USA', 15.00, 0.00, 2.50, 45.48);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent, line_total, fulfillment_status)
VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99, 'FULFILLED'),
(1, 4, 3, 24.99, 10.00, 67.47, 'FULFILLED'),
(2, 2, 1, 2199.99, 0.00, 2199.99, 'FULFILLED'),
(2, 5, 10, 7.99, 0.00, 79.90, 'FULFILLED'),
(3, 4, 1, 24.99, 0.00, 24.99, 'UNFULFILLED');

INSERT INTO audit_log (table_name, operation_type, record_id, old_values, new_values)
VALUES 
('departments', 'INSERT', 1, '{}'::json, '{"department_name": "Software Engineering"}'::json),
('employees', 'INSERT', 1, '{}'::json, '{"email": "alice.smith@example.com"}'::json),
('customers', 'INSERT', 1, '{}'::json, '{"company_name": "Acme Corp"}'::json);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_read_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;