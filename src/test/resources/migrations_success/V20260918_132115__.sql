DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;

CREATE TABLE addresses (
    id SERIAL PRIMARY KEY,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    address_id INT REFERENCES addresses(id),
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    parent_category_id INT REFERENCES categories(id),
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    category_id INT REFERENCES categories(id),
    dimensions JSON DEFAULT '{}'::json,
    weight_grams INT DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address_id INT REFERENCES addresses(id) NOT NULL,
    billing_address_id INT REFERENCES addresses(id) NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL,
    shipping_amount NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) NOT NULL,
    product_id INT REFERENCES products(id) NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO addresses (street, city, state, postal_code, country) VALUES
('123 Main St', 'Springfield', 'IL', '62701', 'USA'),
('456 Market St', 'Chicago', 'IL', '60601', 'USA'),
('789 Broadway', 'New York', 'NY', '10003', 'USA'),
('321 Elm St', 'Boston', 'MA', '02108', 'USA'),
('654 Pine Rd', 'Austin', 'TX', '78701', 'USA');

INSERT INTO customers (first_name, last_name, email, phone_number, address_id, loyalty_points, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 1, 150, '{"tier": "gold", "newsletter": true}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 2, 250, '{"tier": "platinum", "newsletter": false}'::json),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 3, 50, '{"tier": "bronze", "newsletter": true}'::json),
('Alice', 'Williams', 'alice.williams@example.com', '555-0400', 4, 500, '{"tier": "platinum", "newsletter": true}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0500', 5, 10, '{"tier": "bronze", "newsletter": false}'::json);

INSERT INTO categories (name, slug, parent_category_id, description, is_featured) VALUES
('Electronics', 'electronics', NULL, 'Devices and gadgets', TRUE),
('Computers', 'computers', 1, 'Laptops and desktops', TRUE),
('Smartphones', 'smartphones', 1, 'Mobile phones and accessories', TRUE),
('Home & Garden', 'home-garden', NULL, 'Furniture and decor', FALSE),
('Kitchen', 'kitchen', 4, 'Appliances and cookware', FALSE);

INSERT INTO products (name, sku, description, price, cost_price, stock_quantity, category_id, dimensions, weight_grams, is_available) VALUES
('Pro Laptop 15', 'ELEC-LAP-001', 'High performance laptop with 16GB RAM', 1299.99, 900.00, 45, 2, '{"length": 35, "width": 24, "height": 2}'::json, 1800, TRUE),
('Ultra Phone 5G', 'ELEC-PHO-002', 'Latest 5G smartphone with 128GB storage', 899.99, 600.00, 120, 3, '{"length": 15, "width": 7, "height": 1}'::json, 170, TRUE),
('Wireless Mouse', 'ELEC-ACC-003', 'Ergonomic wireless mouse', 29.99, 10.00, 300, 2, '{"length": 10, "width": 6, "height": 4}'::json, 95, TRUE),
('Coffee Maker Deluxe', 'HOME-KIT-004', 'Programmable drip coffee maker', 79.99, 35.00, 60, 5, '{"length": 25, "width": 20, "height": 35}'::json, 2500, TRUE),
('Chef Knife 8-inch', 'HOME-KIT-005', 'High carbon stainless steel chef knife', 49.99, 15.00, 150, 5, '{"length": 33, "width": 5, "height": 2}'::json, 220, TRUE);

INSERT INTO orders (customer_id, order_status, shipping_address_id, billing_address_id, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, notes) VALUES
(1, 'COMPLETED', 1, 1, 1329.98, 106.40, 15.00, 0.00, 1451.38, 'Leave at front door'),
(2, 'PROCESSING', 2, 2, 899.99, 72.00, 10.00, 50.00, 931.99, 'Call before delivery'),
(3, 'PENDING', 3, 3, 79.99, 6.40, 8.00, 0.00, 94.39, NULL),
(4, 'SHIPPED', 4, 4, 1379.98, 110.40, 20.00, 100.00, 1410.38, 'Express shipping requested'),
(5, 'CANCELLED', 5, 5, 29.99, 2.40, 5.00, 0.00, 37.39, 'Cancelled by user');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, fulfillment_status) VALUES
(1, 1, 1, 1299.99, 1299.99, 'FULFILLED'),
(1, 3, 1, 29.99, 29.99, 'FULFILLED'),
(2, 2, 1, 899.99, 899.99, 'PROCESSING'),
(3, 4, 1, 79.99, 79.99, 'UNFULFILLED'),
(4, 1, 1, 1299.99, 1299.99, 'FULFILLED'),
(4, 5, 1, 79.99, 79.99, 'FULFILLED'),
(5, 3, 1, 29.99, 29.99, 'CANCELLED');

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) VALUES
('customers', 1, 'INSERT', '{}'::json, '{"email": "john.doe@example.com"}'::json),
('products', 1, 'INSERT', '{}'::json, '{"sku": "ELEC-LAP-001"}'::json),
('orders', 1, 'UPDATE', '{"order_status": "PENDING"}'::json, '{"order_status": "COMPLETED"}'::json);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE addresses_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_app_user