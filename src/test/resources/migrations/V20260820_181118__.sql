DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    metadata TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address TEXT,
    city VARCHAR(50),
    country VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20),
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_fee NUMERIC(8, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2)
);

CREATE TABLE inventory_items (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL,
    last_restock_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bin_location VARCHAR(20)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, location, budget) VALUES
('Executive', 'New York', 1500000.00),
('Sales', 'Chicago', 800000.00),
('Engineering', 'San Francisco', 2500000.00),
('Human Resources', 'New York', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2015-06-01', 120000.00, 'CEO', TRUE),
(2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2017-03-15', 85000.00, 'Sales Manager', TRUE),
(3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2019-08-20', 110000.00, 'Lead Architect', TRUE),
(4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2021-01-10', 75000.00, 'HR Specialist', FALSE);

INSERT INTO customers (company_name, contact_name, contact_email, phone, address, city, country, postal_code, credit_limit) VALUES
('Acme Corp', 'John Doe', 'john.doe@acme.com', '555-0100', '123 Main St', 'Metropolis', 'USA', '10001', 5000.00),
('Globex Corporation', 'Jane Smith', 'jane.smith@globex.com', '555-0200', '456 Industrial Pkwy', 'Shelbyville', 'USA', '20002', 7500.00),
('Initech', 'Peter Gibbons', 'peter@initech.com', '555-0300', '789 Office Park', 'Austin', 'USA', '73301', 3000.00);

INSERT INTO products (product_name, sku, unit_price, units_in_stock, reorder_level, description) VALUES
('Ergonomic Chair', 'FURN-CHAIR-01', 250.00, 45, 10, 'High-end ergonomic office chair with lumbar support'),
('Standing Desk', 'FURN-DESK-02', 600.00, 20, 5, 'Motorized height-adjustable standing desk'),
('Mechanical Keyboard', 'TECH-KEY-03', 120.00, 150, 25, 'RGB mechanical keyboard with tactile switches'),
('Wireless Mouse', 'TECH-MOU-04', 45.00, 200, 30, 'Ergonomic wireless optical mouse');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, status, shipping_fee, shipping_address, shipping_city, shipping_country, notes) VALUES
(1, 2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 'Completed', 25.00, '123 Main St', 'Metropolis', 'USA', 'Express delivery requested'),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'Processing', 50.00, '456 Industrial Pkwy', 'Shelbyville', 'USA', 'Handle with care'),
(3, 2, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '7 days', NULL, 'Pending', 15.00, '789 Office Park', 'Austin', 'USA', NULL);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_price) VALUES
(1, 1, 250.00, 2, 0.05, (250.00 * 2) * (1.00 - 0.05)),
(1, 3, 120.00, 1, 0.00, (120.00 * 1) * (1.00 - 0.00)),
(2, 2, 600.00, 1, 0.10, (600.00 * 1) * (1.00 - 0.10)),
(2, 4, 45.00, 2, 0.00, (45.00 * 2) * (1.00 - 0.00)),
(3, 3, 120.00, 3, 0.05, (120.00 * 3) * (1.00 - 0.05));

INSERT INTO inventory_items (product_id, warehouse_code, quantity_on_hand, bin_location) VALUES
(1, 'WH-EAST', 25, 'A-12-3'),
(1, 'WH-WEST', 20, 'B-04-1'),
(2, 'WH-EAST', 10, 'C-01-5'),
(2, 'WH-WEST', 10, 'C-02-1'),
(3, 'WH-EAST', 100, 'D-08-2'),
(4, 'WH-EAST', 120, 'D-09-4');

INSERT INTO audit_logs (table_name, operation_type, record_id, details) VALUES
('departments', 'INSERT', 1, 'Initial seeding of departments'),
('employees', 'INSERT', 1, 'Initial seeding of executive employee');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader