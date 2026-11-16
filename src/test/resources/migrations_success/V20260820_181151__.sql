DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2) CHECK (budget >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0.00),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(150) UNIQUE NOT NULL,
    contact_phone VARCHAR(20),
    address_line1 VARCHAR(200),
    address_line2 VARCHAR(200),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_preferred BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON,
    weight_kg NUMERIC(6, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight NUMERIC(8, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(200),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON
);

INSERT INTO departments (department_name, location, budget) VALUES
('Executive', 'New York', 1500000.00),
('Research and Development', 'Boston', 2500000.00),
('Sales and Marketing', 'Chicago', 2000000.00),
('Human Resources', 'San Francisco', 800000.00),
('Finance', 'New York', 1200000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, manager_id, is_active, metadata) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '2015-06-01', 120000.00, 1, NULL, TRUE, '{"level": "executive", "office": "NY-1"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', '2017-03-15', 95000.00, 2, 1, TRUE, '{"level": "senior", "office": "BOS-3"}'),
('Charlie', 'Williams', 'charlie.williams@example.com', '555-0103', '2018-07-20', 85000.00, 3, 1, TRUE, '{"level": "mid", "office": "CHI-2"}'),
('Diana', 'Brown', 'diana.brown@example.com', '555-0104', '2019-01-10', 75000.00, 4, 1, TRUE, '{"level": "mid", "office": "SF-4"}'),
('Ethan', 'Jones', 'ethan.jones@example.com', '555-0105', '2020-11-05', 90000.00, 5, 1, TRUE, '{"level": "senior", "office": "NY-2"}');

INSERT INTO customers (company_name, contact_name, contact_email, contact_phone, address_line1, city, state_province, postal_code, country, credit_limit, is_preferred) VALUES
('Alpha Corp', 'John Doe', 'john.doe@alphacorp.com', '555-1001', '100 First St', 'Seattle', 'WA', '98101', 'USA', 5000.00, TRUE),
('Beta LLC', 'Jane Smith', 'jane.smith@betallc.com', '555-1002', '200 Second Ave', 'Portland', 'OR', '97201', 'USA', 2500.00, FALSE),
('Gamma Inc', 'Robert Fox', 'robert.fox@gammainc.com', '555-1003', '300 Third Blvd', 'Austin', 'TX', '78701', 'USA', 10000.00, TRUE),
('Delta Co', 'Emily White', 'emily.white@deltaco.com', '555-1004', '400 Fourth Rd', 'Denver', 'CO', '80202', 'USA', 1500.00, FALSE),
('Omega Ltd', 'Michael Black', 'michael.black@omegaltd.com', '555-1005', '500 Fifth St', 'Miami', 'FL', '33101', 'USA', 7500.00, TRUE);

INSERT INTO products (product_code, product_name, description, unit_price, units_in_stock, reorder_level, discontinued, supplier_info, weight_kg) VALUES
('PRD-001', 'Enterprise Server X1', 'High performance rackmount server', 2499.99, 15, 3, FALSE, '{"supplier": "TechCorp", "lead_time_days": 14}', 12.50),
('PRD-002', 'Business Laptop Pro', '15-inch display, 16GB RAM, 512GB SSD', 1299.50, 40, 10, FALSE, '{"supplier": "ElectroInc", "lead_time_days": 7}', 1.80),
('PRD-003', 'UltraWide Monitor 34', 'Curved IPS display with USB-C hub', 499.00, 25, 5, FALSE, '{"supplier": "VisionTech", "lead_time_days": 10}', 7.20),
('PRD-004', 'Mechanical Keyboard', 'RGB backlit switches, wireless', 129.99, 100, 20, FALSE, '{"supplier": "KeyPro", "lead_time_days": 5}', 0.95),
('PRD-005', 'Ergonomic Mouse', 'Wireless vertical mouse for office use', 59.99, 150, 25, FALSE, '{"supplier": "KeyPro", "lead_time_days": 5}', 0.25);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, order_status) VALUES
(1, 3, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '5 days', 45.50, 'Alpha Corp', '100 First St', 'Seattle', 'WA', '98101', 'USA', 'Delivered'),
(2, 3, CURRENT_TIMESTAMP - INTERVAL '8 days', CURRENT_TIMESTAMP - INTERVAL '1 day', NULL, 15.00, 'Beta LLC', '200 Second Ave', 'Portland', 'OR', '97201', 'USA', 'Processing'),
(3, 4, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', NULL, 120.00, 'Gamma Inc', '300 Third Blvd', 'Austin', 'TX', '78701', 'USA', 'Shipped'),
(4, 5, CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '4 days', NULL, 22.50, 'Delta Co', '400 Fourth Rd', 'Denver', 'CO', '80202', 'USA', 'Pending'),
(5, 3, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '7 days', NULL, 85.00, 'Omega Ltd', '500 Fifth St', 'Miami', 'FL', '33101', 'USA', 'Pending');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 2499.99, 1, 0.05),
(1, 4, 129.99, 2, 0.00),
(2, 2, 1299.50, 1, 0.10),
(3, 3, 499.00, 4, 0.00),
(3, 5, 59.99, 4, 0.05),
(4, 4, 129.99, 1, 0.00),
(5, 1, 2499.99, 2, 0.15),
(5, 3, 499.00, 2, 0.05);

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, payload) VALUES
('departments', 'INSERT', 1, 'migration_admin', '{"department_name": "Executive"}'),
('employees', 'INSERT', 1, 'migration_admin', '{"email": "alice.smith@example.com"}'),
('products', 'INSERT', 1, 'migration_admin', '{"product_code": "PRD-001"}');

ALTER TABLE departments RENAME COLUMN location TO office_location;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);

ALTER TABLE customers ALTER COLUMN country SET DEFAULT 'United States';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst