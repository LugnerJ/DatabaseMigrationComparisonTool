DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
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
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    registration_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard',
    is_blacklisted BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    is_seasonal BOOLEAN DEFAULT FALSE,
    parent_category_id INT REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(30) UNIQUE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) DEFAULT 'USA',
    order_status VARCHAR(30) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2)
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Alice', 'Smith', 'alice.smith@enterprise.com', 75000.00, 'Executive');

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Bob', 'Jones', 'bob.jones@enterprise.com', 55000.00, 'Sales');

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Charlie', 'Brown', 'charlie.brown@enterprise.com', 60000.00, 'Logistics');

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, loyalty_tier) 
VALUES ('Acme Corp', 'Road Runner', 'runner@acme.com', 50000.00, 'Gold');

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, loyalty_tier) 
VALUES ('Globex Corporation', 'Hank Scorpio', 'scorpio@globex.com', 100000.00, 'Platinum');

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, loyalty_tier) 
VALUES ('Initech', 'Peter Gibbons', 'peter@initech.com', 5000.00, 'Silver');

INSERT INTO categories (category_name, description, is_seasonal) 
VALUES ('Electronics', 'Devices, gadgets, and components', FALSE);

INSERT INTO categories (category_name, description, is_seasonal) 
VALUES ('Winter Gear', 'Clothing and tools for cold weather', TRUE);

INSERT INTO categories (category_name, description, is_seasonal) 
VALUES ('Office Supplies', 'Paper, pens, desks, and chairs', FALSE);

INSERT INTO products (product_code, product_name, category_id, unit_price, units_in_stock, weight_kg) 
VALUES ('EL-001', 'Quantum Laptop 15', 1, 1200.00, 45, 2.100);

INSERT INTO products (product_code, product_name, category_id, unit_price, units_in_stock, weight_kg) 
VALUES ('EL-002', 'Ergonomic Mechanical Keyboard', 1, 150.00, 120, 0.900);

INSERT INTO products (product_code, product_name, category_id, unit_price, units_in_stock, weight_kg) 
VALUES ('WN-101', 'Thermal Parka', 2, 250.00, 60, 1.500);

INSERT INTO products (product_code, product_name, category_id, unit_price, units_in_stock, weight_kg) 
VALUES ('OF-501', 'Standing Desk Converter', 3, 300.00, 30, 14.500);

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (1, 2, 25.50, 'Acme Corp Warehouse', '123 Desert Way', 'Phoenix', 'USA', 'Shipped');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (2, 2, 120.00, 'Globex Volcano Lair', '1 Volcano Ave', 'Sector 7', 'USA', 'Processing');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (3, 3, 10.00, 'Initech Cubicle 42', '412 Software Rd', 'Austin', 'USA', 'Delivered');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total) 
VALUES (1, 1, 1200.00, 2, 0.05, 2280.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total) 
VALUES (1, 2, 150.00, 5, 0.10, 675.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total) 
VALUES (2, 1, 1200.00, 10, 0.15, 10200.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total) 
VALUES (3, 4, 300.00, 1, 0.00, 300.00);

INSERT INTO audit_log (table_name, operation_type, record_id, payload) 
VALUES ('employees', 'INSERT', 1, 'Initial seed for Alice Smith');

INSERT INTO audit_log (table_name, operation_type, record_id, payload) 
VALUES ('customers', 'INSERT', 1, 'Initial seed for Acme Corp');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

COMMIT