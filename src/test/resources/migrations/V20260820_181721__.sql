DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    metadata TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'ACTIVE',
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    preferences TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_featured BOOLEAN DEFAULT FALSE,
    slug VARCHAR(200) UNIQUE NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    available_from DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    tracking_number VARCHAR(150)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    client_ip VARCHAR(50)
);

INSERT INTO regions (region_name, country_code, tax_rate, metadata) VALUES 
('North America', 'USA', 0.0825, '{"currency": "USD", "zone": "PST"}'),
('Western Europe', 'DEU', 0.1900, '{"currency": "EUR", "zone": "CET"}'),
('East Asia', 'JPN', 0.1000, '{"currency": "JPY", "zone": "JST"}'),
('Latin America', 'BRA', 0.1700, '{"currency": "BRL", "zone": "BRT"}'),
('Oceania', 'AUS', 0.1000, '{"currency": "AUD", "zone": "AEST"}');

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, loyalty_points, credit_limit) VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '555-0101', 150, 5000.00),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '555-0202', 320, 7500.00),
(3, 'Hiroshi', 'Tanaka', 'hiroshi.tanaka@example.com', '555-0303', 450, 10000.00),
(4, 'Maria', 'Silva', 'maria.silva@example.com', '555-0404', 80, 2500.00),
(5, 'Liam', 'O Connor', 'liam.oconnor@example.com', '555-0505', 600, 12000.00);

INSERT INTO categories (category_name, description, slug, is_featured) VALUES 
('Electronics', 'Gadgets and electronic devices', 'electronics', TRUE),
('Computers', 'Laptops, desktops and accessories', 'computers', TRUE),
('Home Appliances', 'Kitchen and home cleaning appliances', 'home-appliances', FALSE),
('Books', 'Fiction, non-fiction and technical books', 'books', FALSE),
('Clothing', 'Apparel for men, women and children', 'clothing', TRUE);

INSERT INTO products (category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg) VALUES 
(1, 'ELEC-001', 'Smartphone X', 'Latest generation flagship smartphone', 999.99, 600.00, 150, 0.180),
(1, 'ELEC-002', 'Wireless Earbuds', 'Noise-cancelling bluetooth earbuds', 199.99, 90.00, 300, 0.050),
(2, 'COMP-001', 'Pro Laptop 16', 'High-performance laptop for professionals', 2499.99, 1600.00, 75, 2.100),
(2, 'COMP-002', 'Mechanical Keyboard', 'RGB backlit mechanical keyboard', 129.99, 50.00, 200, 0.950),
(3, 'HOME-001', 'Smart Coffee Maker', 'WiFi-enabled programmable coffee machine', 149.99, 70.00, 120, 3.500);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, discount_amount, total_amount, tracking_number) VALUES 
(1, 'COMPLETED', '123 Main St, Seattle, WA', '123 Main St, Seattle, WA', 15.00, 50.00, 1164.98, 'TRK1000123'),
(2, 'SHIPPED', '456 Rue de Paris, Berlin', '456 Rue de Paris, Berlin', 25.00, 0.00, 2624.98, 'TRK1000124'),
(3, 'PROCESSING', '7-2-1 Ginza, Tokyo', '7-2-1 Ginza, Tokyo', 30.00, 20.00, 309.98, 'TRK1000125'),
(4, 'PENDING', 'Av. Paulista 1000, Sao Paulo', 'Av. Paulista 1000, Sao Paulo', 40.00, 0.00, 129.99, NULL),
(5, 'COMPLETED', '88 George St, Sydney', '88 George St, Sydney', 20.00, 10.00, 209.98, 'TRK1000126');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status) VALUES 
(1, 1, 1, 999.99, 50.00, 949.99, 'FULFILLED'),
(1, 2, 1, 199.99, 0.00, 199.99, 'FULFILLED'),
(2, 3, 1, 2499.99, 0.00, 2499.99, 'FULFILLED'),
(3, 2, 1, 199.99, 10.00, 189.99, 'PROCESSING'),
(3, 4, 1, 129.99, 10.00, 119.99, 'PROCESSING'),
(4, 4, 1, 129.99, 0.00, 129.99, 'UNFULFILLED'),
(5, 5, 1, 149.99, 10.00, 139.99, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, client_ip) VALUES 
('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "email": "john.doe@example.com"}', '192.168.1.10'),
('products', 3, 'UPDATE', '{"stock_quantity": 80}', '{"stock_quantity": 75}', '192.168.1.15'),
('orders', 2, 'UPDATE', '{"order_status": "PROCESSING"}', '{"order_status": "SHIPPED"}', '192.168.1.20');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON orders, order_items, customers TO app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq, orders_order_id_seq, order_items_order_item_id_seq TO app_user