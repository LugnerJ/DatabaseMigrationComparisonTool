DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user_read;
DROP ROLE IF EXISTS app_user_write;
DROP ROLE IF EXISTS app_admin;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    membership_level VARCHAR(20) DEFAULT 'BRONZE'
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'PENDING',
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE ROLE app_user_read WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (department_name, office_location) VALUES ('Sales', 'New York');
INSERT INTO departments (department_name, office_location) VALUES ('Logistics', 'Chicago');
INSERT INTO departments (department_name, office_location) VALUES ('IT', 'San Francisco');
INSERT INTO departments (department_name, office_location) VALUES ('HR', 'Austin');
INSERT INTO departments (department_name, office_location) VALUES ('Finance', 'Boston');

INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('John', 'Doe', 'john.doe@example.com', 'GOLD');
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'SILVER');
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 'PLATINUM');
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('Bob', 'Davis', 'bob.davis@example.com', 'BRONZE');
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('Charlie', 'Wilson', 'charlie.wilson@example.com', 'GOLD');

INSERT INTO products (product_name, sku, base_price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (product_name, sku, base_price, stock_quantity) VALUES ('Mouse', 'MSE-002', 25.00, 200);
INSERT INTO products (product_name, sku, base_price, stock_quantity) VALUES ('Keyboard', 'KBD-003', 45.00, 150);
INSERT INTO products (product_name, sku, base_price, stock_quantity) VALUES ('Monitor', 'MON-004', 300.00, 80);
INSERT INTO products (product_name, sku, base_price, stock_quantity) VALUES ('Desk Chair', 'CHR-005', 150.00, 30);

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'COMPLETED');
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 45.00, 'PROCESSING');
INSERT INTO orders (customer_id, total_amount, status) VALUES (3, 300.00, 'SHIPPED');
INSERT INTO orders (customer_id, total_amount, status) VALUES (4, 150.00, 'PENDING');
INSERT INTO orders (customer_id, total_amount, status) VALUES (5, 75.00, 'CANCELLED');

ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);