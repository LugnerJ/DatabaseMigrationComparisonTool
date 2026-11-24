DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS stores CASCADE;
DROP TABLE IF EXISTS regions CASCADE;
DROP TABLE IF EXISTS system_metrics CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS store_manager;
DROP USER IF EXISTS inventory_clerk;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL DEFAULT 'United States',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSON NOT NULL DEFAULT '{}'::json
);

CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    region_id INT NOT NULL,
    store_code VARCHAR(20) NOT NULL UNIQUE,
    store_name VARCHAR(150) NOT NULL,
    square_footage INT NOT NULL,
    opening_date DATE NOT NULL,
    manager_name VARCHAR(100),
    is_open BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_stores_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_store FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INT NOT NULL DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    preferred_language VARCHAR(10) NOT NULL DEFAULT 'en',
    is_guest BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT,
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) NOT NULL DEFAULT 0.000,
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    manufacturer VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    max_stock_level INT NOT NULL DEFAULT 100,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_store_product UNIQUE (store_id, product_id),
    CONSTRAINT fk_inventory_store FOREIGN KEY (store_id) REFERENCES stores(store_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    employee_id INT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) NOT NULL,
    shipping_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_store FOREIGN KEY (store_id) REFERENCES stores(store_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(150) NOT NULL,
    metric_value NUMERIC(15, 4) NOT NULL,
    metric_tags JSON NOT NULL DEFAULT '{}'::json,
    recorded_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO store_manager;
GRANT CONNECT ON DATABASE postgres TO inventory_clerk;

GRANT USAGE ON SCHEMA public TO store_manager;
GRANT USAGE ON SCHEMA public TO inventory_clerk;

GRANT SELECT, INSERT, UPDATE ON regions TO store_manager;
GRANT SELECT, INSERT, UPDATE ON stores TO store_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO store_manager;
GRANT SELECT, INSERT, UPDATE ON customers TO store_manager;
GRANT SELECT, INSERT, UPDATE ON categories TO store_manager;
GRANT SELECT, INSERT, UPDATE ON products TO store_manager;
GRANT SELECT, INSERT, UPDATE ON inventory TO store_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO store_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO store_manager;

GRANT SELECT, UPDATE ON inventory TO inventory_clerk;
GRANT SELECT ON products TO inventory_clerk;
GRANT SELECT ON stores TO inventory_clerk;
GRANT SELECT ON categories TO inventory_clerk;
GRANT INSERT ON audit_logs TO inventory_clerk;

REVOKE DELETE ON employees FROM store_manager;
REVOKE DELETE ON orders FROM store_manager;

INSERT INTO regions (region_code, region_name, country, metadata) 
VALUES ('US-EAST', 'United States East Region', 'United States', '{"timezone": "America/New_York", "district_count": 5}'::json);

INSERT INTO stores (region_id, store_code, store_name, square_footage, opening_date, manager_name) 
VALUES (1, 'STR-101', 'Manhattan Flagship Store', 15000, '2020-05-15', 'Alice Smith');

INSERT INTO employees (store_id, first_name, last_name, email, phone, hire_date, salary, job_title) 
VALUES (1, 'Bob', 'Johnson', 'bob.johnson@store.com', '555-0199', '2021-01-10', 65000.00, 'Assistant Manager');

INSERT INTO categories (category_name, category_slug, description, is_featured, display_order) 
VALUES ('Electronics', 'electronics', 'Consumer electronic devices and accessories', TRUE, 1);

INSERT INTO products (category_id, sku, product_name, description, unit_price, weight_kg, manufacturer) 
VALUES (1, 'ELC-998877', 'Ultra HD Smart TV 55-inch', '4K High Definition Smart Television with HDR', 499.99, 14.500, 'ElectroCorp');

INSERT INTO inventory (store_id, product_id, quantity_on_hand, quantity_reserved, reorder_threshold, max_stock_level) 
VALUES (1, 1, 25, 2, 5, 50);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points) 
VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', '555-9876', 150);

INSERT INTO orders (customer_id, store_id, employee_id, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address) 
VALUES (1, 1, 1, 'COMPLETED', 499.99, 40.00, 15.00, 554.99, '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status) 
VALUES (1, 1, 1, 499.99, 0.00, 499.99, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, new_values) 
VALUES ('orders', 1, 'INSERT', '{"order_id": 1, "total_amount": 554.99}'::json);

INSERT INTO system_metrics (metric_name, metric_value, metric_tags) 
VALUES ('database_initialization_status', 1.0000, '{"version": "1.0", "environment": "production"}'::json)