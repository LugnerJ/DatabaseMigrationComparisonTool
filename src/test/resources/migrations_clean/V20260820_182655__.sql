DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_preferred BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    freight_charge NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) UNIQUE,
    stock_quantity INTEGER NOT NULL,
    reorder_level INTEGER NOT NULL,
    warehouse_location VARCHAR(50) NOT NULL,
    last_restocked TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, budget) VALUES 
('Executive', 1500000.00),
('Research and Development', 2500000.00),
('Sales and Marketing', 2000000.00),
('Human Resources', 800000.00),
('Customer Support', 600000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, is_active, metadata) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '2015-06-15', 120000.00, 1, TRUE, '{"level": "senior", "clearance": "top"}'),
('Bob', 'Jones', 'bob.jones@enterprise.com', '2017-03-22', 95000.00, 2, TRUE, '{"level": "mid", "clearance": "standard"}'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '2019-11-01', 85000.00, 3, TRUE, '{"level": "mid", "clearance": "standard"}'),
('Diana', 'Prince', 'diana.prince@enterprise.com', '2020-01-10', 70000.00, 4, TRUE, '{"level": "junior", "clearance": "standard"}'),
('Evan', 'Wright', 'evan.wright@enterprise.com', '2021-08-19', 65000.00, 5, TRUE, '{"level": "junior", "clearance": "low"}');

INSERT INTO customers (company_name, contact_name, contact_email, phone_number, credit_limit, is_preferred) VALUES 
('Acme Corp', 'Road Runner', 'runner@acme.com', '555-0100', 15000.00, TRUE),
('Globex Corporation', 'Hank Scorpio', 'scorpio@globex.com', '555-0200', 50000.00, TRUE),
('Soylent Corp', 'Charlton Heston', 'charlton@soylent.com', '555-0300', 5000.00, FALSE),
('Initech', 'Bill Lumbergh', 'bill@initech.com', '555-0400', 10000.00, FALSE),
('Umbrella Corporation', 'Albert Wesker', 'wesker@umbrella.com', '555-0500', 100000.00, TRUE);

INSERT INTO products (product_code, product_name, description, unit_price, weight_kg, is_discontinued) VALUES 
('PRD-001', 'Anvil Standard', 'Heavy iron anvil for general use', 150.00, 45.500, FALSE),
('PRD-002', 'Rocket Skis', 'High-speed transportation device', 1200.50, 12.200, FALSE),
('PRD-003', 'Dehydrated Water', 'Just add water to make water', 9.99, 0.100, FALSE),
('PRD-004', 'T-Virus Sample', 'Handle with extreme caution', 9999.99, 0.500, TRUE),
('PRD-005', 'Red Stapler', 'Bright red office stapler', 25.00, 0.450, FALSE);

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, status, shipping_address, shipping_city, shipping_country, freight_charge) VALUES 
(1, 3, '2023-01-15', '2023-01-12', 'COMPLETED', '123 Desert Way', 'Phoenix', 'USA', 45.00),
(2, 3, '2023-02-20', '2023-02-18', 'COMPLETED', 'Volcano Lair 1', 'Dover', 'USA', 250.00),
(3, 3, '2023-03-05', NULL, 'PROCESSING', '742 Evergreen Terrace', 'Springfield', 'USA', 12.50),
(4, 5, '2023-04-10', '2023-04-11', 'COMPLETED', '4122 Abbott St', 'Austin', 'USA', 8.00),
(5, 1, '2023-05-01', NULL, 'PENDING', 'Raccoon City Plaza', 'Raccoon City', 'USA', 500.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount_percentage) VALUES 
(1, 1, 150.00, 2, 0.00),
(1, 3, 9.99, 10, 5.00),
(2, 2, 1200.50, 1, 10.00),
(3, 5, 25.00, 5, 0.00),
(4, 3, 9.99, 2, 0.00),
(5, 4, 9999.99, 1, 0.00),
(5, 2, 1200.50, 2, 15.00);

INSERT INTO inventory (product_id, stock_quantity, reorder_level, warehouse_location) VALUES 
(1, 50, 10, 'WH-A1'),
(2, 5, 2, 'WH-A2'),
(3, 500, 50, 'WH-B1'),
(4, 0, 5, 'WH-SECURE'),
(5, 150, 25, 'WH-C3');

INSERT INTO audit_log (table_name, operation_type, record_id, details) VALUES 
('departments', 'INSERT', 1, 'Initial seed of Executive department'),
('employees', 'INSERT', 1, 'Initial seed of Alice Smith'),
('products', 'INSERT', 1, 'Initial seed of Anvil Standard');

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE audit_log OWNER TO migration_admin