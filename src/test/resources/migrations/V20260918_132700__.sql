DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS store_locations CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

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
    country_name VARCHAR(100) DEFAULT 'United States',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE store_locations (
    store_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    store_name VARCHAR(150) NOT NULL,
    postal_code VARCHAR(20),
    square_footage INTEGER CHECK (square_footage > 0),
    opened_date DATE DEFAULT CURRENT_DATE,
    metadata JSON DEFAULT '{}',
    CONSTRAINT fk_store_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    account_status VARCHAR(50) DEFAULT 'ACTIVE',
    registration_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INTEGER REFERENCES store_locations(store_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) CHECK (salary > 0.00),
    employment_type VARCHAR(50) DEFAULT 'FULL_TIME'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    cost_price NUMERIC(10, 2) NOT NULL CHECK (cost_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_grams NUMERIC(8, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    store_id INTEGER REFERENCES store_locations(store_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_amount >= 0.00),
    discount_applied NUMERIC(10, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_sale NUMERIC(10, 2) NOT NULL CHECK (unit_price_at_sale >= 0.00),
    subtotal NUMERIC(12, 2) NOT NULL CHECK (subtotal >= 0.00)
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON DEFAULT '{}'
);

INSERT INTO regions (region_code, region_name, country_name) VALUES 
('NA-EAST', 'North America East', 'United States'),
('NA-WEST', 'North America West', 'United States'),
('EU-CENTRAL', 'Europe Central', 'Germany');

INSERT INTO store_locations (region_id, store_name, postal_code, square_footage, metadata) VALUES 
(1, 'New York Flagship', '10001', 15000, '{"floors": 3, "parking": false}'),
(2, 'San Francisco Hub', '94102', 12000, '{"floors": 2, "parking": true}'),
(3, 'Berlin Central', '10115', 18000, '{"floors": 4, "parking": true}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points) VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', 450),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 10);

INSERT INTO employees (store_id, manager_id, first_name, last_name, email, salary, employment_type) VALUES 
(1, NULL, 'David', 'Manager', 'david.manager@example.com', 85000.00, 'FULL_TIME'),
(1, 1, 'Eve', 'Clerk', 'eve.clerk@example.com', 45000.00, 'FULL_TIME'),
(2, NULL, 'Frank', 'Director', 'frank.director@example.com', 95000.00, 'FULL_TIME');

INSERT INTO categories (parent_category_id, category_name, description, display_order) VALUES 
(NULL, 'Electronics', 'Electronic devices and accessories', 1),
(1, 'Computers', 'Laptops, desktops, and components', 1),
(1, 'Smartphones', 'Mobile phones and wearables', 2);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, stock_quantity, weight_grams, attributes) VALUES 
(2, 'COMP-LAP-001', 'Pro Laptop 15', 1200.00, 800.00, 50, 1800.00, '{"brand": "TechCorp", "ram": "16GB"}'),
(2, 'COMP-DESk-002', 'Gaming Desktop', 1800.00, 1200.00, 20, 7500.00, '{"brand": "GameMax", "gpu": "RTX 4080"}'),
(3, 'PHONE-SM-003', 'Smart Phone X', 999.99, 600.00, 100, 200.00, '{"brand": "PhoneCo", "storage": "256GB"}');

INSERT INTO orders (customer_id, store_id, employee_id, order_status, shipping_address, total_amount, discount_applied) VALUES 
(1, 1, 2, 'COMPLETED', '123 Broadway, New York, NY 10001', 1200.00, 0.00),
(2, 2, 3, 'PENDING', '456 Market St, San Francisco, CA 94104', 2799.98, 50.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_sale, subtotal) VALUES 
(1, 1, 1, 1200.00, 1200.00),
(2, 2, 1, 1800.00, 1800.00),
(2, 3, 1, 999.98, 999.98);

INSERT INTO audit_log (table_name, operation_type, record_id, payload) VALUES 
('products', 'INSERT', 1, '{"sku": "COMP-LAP-001"}'),
('products', 'INSERT', 2, '{"sku": "COMP-DESk-002"}'),
('products', 'INSERT', 3, '{"sku": "PHONE-SM-003"}');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT CONNECT ON DATABASE postgres TO store_manager, inventory_clerk;
GRANT USAGE ON SCHEMA public TO store_manager, inventory_clerk;

GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO store_manager;
GRANT SELECT ON products, categories, store_locations, regions TO store_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON products, categories TO inventory_clerk;
GRANT SELECT ON store_locations, regions, order_items TO inventory_clerk;

ALTER TABLE regions OWNER TO migration_admin;
ALTER TABLE store_locations OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_log OWNER TO migration_admin