DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS regions;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL DEFAULT 'United States',
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    birth_date DATE,
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    loyalty_tier VARCHAR(20) NOT NULL DEFAULT 'BRONZE',
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    preferences JSON,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    is_full_time BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    unit_cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    dimensions JSON,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50) NOT NULL,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_pct NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

INSERT INTO regions (region_code, region_name, country_name, tax_rate) 
VALUES ('US-EAST', 'United States East Coast', 'United States', 0.0875);

INSERT INTO regions (region_code, region_name, country_name, tax_rate) 
VALUES ('US-WEST', 'United States West Coast', 'United States', 0.0925);

INSERT INTO categories (category_code, category_name, description, display_order, is_featured) 
VALUES ('ELC', 'Electronics', 'Electronic devices, gadgets and components.', 1, TRUE);

INSERT INTO categories (parent_category_id, category_code, category_name, description, display_order, is_featured) 
VALUES (1, 'CMP', 'Computers', 'Desktop computers, laptops, notebooks and servers.', 1, TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier, region_id, is_verified) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', '555-0100', 5000.00, 'GOLD', 1, TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier, region_id, is_verified) 
VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '555-0200', 2500.00, 'SILVER', 2, TRUE);

INSERT INTO employees (first_name, last_name, email, job_title, department, salary, is_full_time) 
VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 'Sales Manager', 'Sales', 75000.00, TRUE);

INSERT INTO products (category_id, sku, product_name, description, unit_price, unit_cost, weight_kg, stock_quantity, reorder_threshold) 
VALUES (2, 'LAPTOP-PRO-15', 'Pro Laptop 15-inch', 'High performance laptop with 16GB RAM and 512GB SSD.', 1299.99, 850.00, 1.850, 45, 5);

INSERT INTO products (category_id, sku, product_name, description, unit_price, unit_cost, weight_kg, stock_quantity, reorder_threshold) 
VALUES (2, 'MOUSE-WL-01', 'Wireless Optical Mouse', 'Ergonomic wireless mouse with USB receiver.', 29.99, 10.00, 0.120, 200, 25);

INSERT INTO orders (order_reference, customer_id, employee_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount, payment_method) 
VALUES ('ORD-2023-0001', 1, 1, 'COMPLETED', '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', 1329.98, 116.37, 15.00, 1461.35, 'CREDIT_CARD');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct, line_total) 
VALUES (1, 1, 1, 1299.99, 0.00, 1299.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct, line_total) 
VALUES (1, 2, 1, 29.99, 0.00, 29.99);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, performed_by) 
VALUES ('orders', 1, 'INSERT', NULL, '{"order_reference": "ORD-2023-0001", "total_amount": 1461.35}', 'migration_admin');

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_products_category_id ON products(category_id)