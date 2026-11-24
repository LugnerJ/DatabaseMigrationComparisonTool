DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_entry;
CREATE USER data_entry WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS regions;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) UNIQUE NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    department_code VARCHAR(20) UNIQUE NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    cost_center VARCHAR(50),
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE DEFAULT CURRENT_DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(5, 2) DEFAULT 0.00,
    job_title VARCHAR(100) NOT NULL,
    is_full_time BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    product_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    customer_name VARCHAR(150) NOT NULL,
    customer_email VARCHAR(150) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER DEFAULT 1 NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payload TEXT
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT USAGE ON SCHEMA public TO data_entry;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO report_viewer;

GRANT SELECT, INSERT, UPDATE ON regions TO data_entry;
GRANT SELECT, INSERT, UPDATE ON departments TO data_entry;
GRANT SELECT, INSERT, UPDATE ON employees TO data_entry;
GRANT SELECT, INSERT, UPDATE ON products TO data_entry;
GRANT SELECT, INSERT, UPDATE ON orders TO data_entry;
GRANT SELECT, INSERT, UPDATE ON order_items TO data_entry;
GRANT SELECT, INSERT ON audit_logs TO data_entry;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_entry;

INSERT INTO regions (region_code, region_name) 
VALUES ('NA', 'North America'), ('EU', 'Europe'), ('APAC', 'Asia-Pacific');

INSERT INTO departments (region_id, department_code, department_name, budget, cost_center) 
VALUES 
(1, 'NA_EXEC', 'North America Executive', 1500000.00, 'CC-100'),
(1, 'NA_SALES', 'North America Sales', 3500000.00, 'CC-101'),
(2, 'EU_OPS', 'Europe Operations', 2000000.00, 'CC-200');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title) 
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '555-0100', '2020-01-15', 120000.00, 'Director'),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0200', '2021-03-22', 85000.00, 'Sales Representative'),
(3, 'Charlie', 'Brown', 'charlie.brown@example.com', '555-0300', '2019-07-11', 95000.00, 'Operations Manager');

INSERT INTO products (sku, product_name, category, unit_price, units_in_stock, product_description) 
VALUES 
('SKU-001', 'Enterprise Server Pro', 'Hardware', 2500.00, 45, 'High performance server for enterprise workloads'),
('SKU-002', 'Cloud Gateway Router', 'Networking', 850.00, 120, 'Secure cloud gateway routing device'),
('SKU-003', 'Database Management Suite', 'Software', 1200.00, 500, 'Comprehensive database license package');

INSERT INTO orders (employee_id, customer_name, customer_email, status, shipping_address, shipping_city, shipping_country, shipping_cost, tax_amount, total_amount) 
VALUES 
(2, 'Acme Corp Procurement', 'procurement@acme.test', 'COMPLETED', '123 Industrial Way', 'New York', 'USA', 150.00, 420.00, 5870.00),
(2, 'Global Logistics Ltd', 'orders@globallogistics.test', 'PROCESSING', '456 Harbor Avenue', 'London', 'UK', 250.00, 212.50, 2962.50);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, line_total) 
VALUES 
(1, 1, 2, 2500.00, 0.00, 5000.00),
(1, 2, 1, 850.00, 50.00, 800.00),
(2, 3, 2, 1200.00, 100.00, 2300.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, payload) 
VALUES 
('orders', 'INSERT', 1, 'Initial creation of order 1'),
('orders', 'INSERT', 2, 'Initial creation of order 2')