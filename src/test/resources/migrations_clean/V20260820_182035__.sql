DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    rating INTEGER,
    metadata TEXT,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    sku VARCHAR(64) UNIQUE NOT NULL,
    weight_kg NUMERIC(8, 3)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    employee_id INTEGER REFERENCES employees(employee_id) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending' NOT NULL,
    shipping_address TEXT NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', 75000.00, 'Sales'),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', 82000.00, 'Engineering'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', 65000.00, 'Marketing');

INSERT INTO customers (company_name, contact_name, contact_email, country, credit_limit, rating)
VALUES 
('Acme Corp', 'John Doe', 'jdoe@acmecorp.com', 'USA', 25000.00, 5),
('Globex Corporation', 'Jane Smith', 'jsmith@globex.com', 'Canada', 15000.00, 4),
('Initech', 'Peter Gibbons', 'pgibbons@initech.com', 'USA', 5000.00, 3);

INSERT INTO categories (category_name, description)
VALUES 
('Electronics', 'Devices, gadgets and electronic components'),
('Office Supplies', 'Paper, pens, desks, and general stationery'),
('Software', 'Licenses, enterprise subscriptions, and tools');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku, weight_kg)
VALUES 
('Enterprise Router X100', 1, 499.99, 45, 'EL-RTE-X100', 2.500),
('Ergonomic Office Chair', 2, 249.50, 120, 'OS-CHR-ERG', 14.200),
('Cloud Database License (1 Year)', 3, 1200.00, 500, 'SW-DB-1YR', 0.000);

INSERT INTO orders (customer_id, employee_id, status, shipping_address, freight_charge, tax_amount)
VALUES 
(1, 1, 'Processing', '123 Main St, Springfield, USA', 25.00, 40.00),
(2, 2, 'Completed', '456 Maple Rd, Toronto, Canada', 50.00, 95.50);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES 
(1, 1, 499.99, 2, 0.05),
(1, 2, 249.50, 4, 0.10),
(2, 3, 1200.00, 1, 0.00);

GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE customers ADD COLUMN tax_identifier VARCHAR(30);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

DROP VIEW IF EXISTS v_order_summary;
CREATE VIEW v_order_summary AS
SELECT 
    o.order_id,
    c.company_name,
    e.first_name || ' ' || e.last_name AS employee_name,
    o.order_date,
    o.status,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount)) + o.freight_charge + o.tax_amount AS total_cost
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.company_name, e.first_name, e.last_name, o.order_date, o.status, o.freight_charge, o.tax_amount;

GRANT SELECT ON v_order_summary TO report_viewer;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_country ON customers(country);
CREATE INDEX idx_employees_department ON employees(department)