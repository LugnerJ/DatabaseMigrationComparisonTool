DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_audit_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS transaction_items CASCADE;
DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100) DEFAULT 'Main City',
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    performance_score INT,
    metadata JSON DEFAULT '{}',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255) UNIQUE,
    credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
    customer_tier VARCHAR(20) DEFAULT 'STANDARD',
    registration_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_code)
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    payment_method VARCHAR(50) DEFAULT 'CREDIT_CARD',
    order_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE transaction_items (
    item_id SERIAL PRIMARY KEY,
    transaction_id INT REFERENCES transactions(transaction_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price_at_sale NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    additional_info JSON DEFAULT '{}'
);

INSERT INTO departments (department_code, department_name, location_city, budget) 
VALUES ('ENG-01', 'Engineering', 'San Francisco', 5000000.00);

INSERT INTO departments (department_code, department_name, location_city, budget) 
VALUES ('MKT-01', 'Marketing', 'New York', 2000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata) 
VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', 120000.00, 9, '{"level": "Senior", "remote": true}');

INSERT INTO employees (department_id, first_name, last_name, email, salary, performance_score, metadata) 
VALUES (2, 'Bob', 'Jones', 'bob.jones@example.com', 95000.00, 7, '{"level": "Mid", "remote": false}');

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, customer_tier, is_verified) 
VALUES ('Acme Corporation', 'Road Runner', 'runner@acme.com', 50000.00, 'GOLD', TRUE);

INSERT INTO customers (company_name, contact_name, contact_email, credit_limit, customer_tier, is_verified) 
VALUES ('Globex Corporation', 'Hank Scorpio', 'scorpio@globex.com', 100000.00, 'PLATINUM', TRUE);

INSERT INTO products (sku, product_name, category, unit_price, weight_kg, attributes) 
VALUES ('SKU-998877', 'Enterprise Server X1', 'Hardware', 2500.00, 14.500, '{"rack_units": 2, "power_watts": 750}');

INSERT INTO products (sku, product_name, category, unit_price, weight_kg, attributes) 
VALUES ('SKU-112233', 'Cloud OS License', 'Software', 600.00, 0.000, '{"license_type": "perpetual", "users": 50}');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_level, last_restock_date) 
VALUES (1, 'WH-WEST', 45, 5, CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_level, last_restock_date) 
VALUES (2, 'WH-EAST', 500, 50, CURRENT_TIMESTAMP);

INSERT INTO transactions (customer_id, employee_id, total_amount, payment_method, order_status) 
VALUES (1, 1, 3100.00, 'WIRE_TRANSFER', 'COMPLETED');

INSERT INTO transaction_items (transaction_id, product_id, quantity, unit_price_at_sale, discount_applied) 
VALUES (1, 1, 1, 2500.00, 0.00);

INSERT INTO transaction_items (transaction_id, product_id, quantity, unit_price_at_sale, discount_applied) 
VALUES (1, 2, 1, 600.00, 0.00);

INSERT INTO audit_log (table_name, operation_type, record_id, additional_info) 
VALUES ('transactions', 'INSERT', 1, '{"status": "success", "note": "Initial migration seed data inserted"}');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_audit_user;

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE transactions OWNER TO migration_admin;
ALTER TABLE transaction_items OWNER TO migration_admin;
ALTER TABLE audit_log OWNER TO migration_admin