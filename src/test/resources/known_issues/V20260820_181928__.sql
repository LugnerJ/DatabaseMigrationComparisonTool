DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    cost_price NUMERIC(12, 4) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    dimensions BYTEA,
    is_discontinued BOOLEAN DEFAULT FALSE,
    product_attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL,
    shipping_amount NUMERIC(14, 4) NOT NULL,
    discount_amount NUMERIC(14, 4) DEFAULT 0.0000,
    total_amount NUMERIC(14, 4) NOT NULL,
    order_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL,
    unit_sale_price NUMERIC(12, 4) NOT NULL,
    total_line_amount NUMERIC(14, 4) NOT NULL,
    item_status VARCHAR(30) DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values JSON,
    new_values JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO migration_app;
GRANT SELECT ON products, categories, regions TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_analyst;

INSERT INTO regions (region_code, region_name, country_code) VALUES 
('NA-EAST', 'North America East', 'US'),
('NA-WEST', 'North America West', 'US'),
('EU-CENTRAL', 'Europe Central', 'DE'),
('AP-SOUTH', 'Asia Pacific South', 'SG');

INSERT INTO categories (category_name, category_slug, description, display_order) VALUES 
('Electronics', 'electronics', 'Electronic devices and accessories', 1),
('Computers', 'computers', 'Laptops, desktops, and components', 2),
('Home & Garden', 'home-garden', 'Household goods and gardening tools', 3);

INSERT INTO categories (parent_category_id, category_name, category_slug, description, display_order) VALUES 
(1, 'Smartphones', 'smartphones', 'Mobile phones and communication devices', 1),
(1, 'Audio', 'audio', 'Headphones, speakers, and sound systems', 2),
(2, 'Laptops', 'laptops', 'Portable computers and workstations', 1);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, loyalty_points, metadata) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150, '{"tier": "gold", "preferred_contact": "email"}'),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 85, '{"tier": "silver", "preferred_contact": "phone"}'),
(3, 'Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 300, '{"tier": "platinum", "preferred_contact": "email"}'),
(4, 'Diana', 'Prince', 'diana.prince@example.com', '555-0404', 10, '{"tier": "bronze", "preferred_contact": "email"}');

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, stock_quantity, product_attributes) VALUES 
(4, 'PHONE-001', 'SuperPhone X', 999.9900, 600.0000, 50, '{"brand": "TechCorp", "color": "Black", "storage": "128GB"}'),
(5, 'AUDIO-001', 'NoiseCancelling Pro', 249.9900, 120.0000, 120, '{"brand": "SoundWave", "type": "Over-Ear"}'),
(6, 'LAP-001', 'DevStation 15', 1499.9900, 950.0000, 30, '{"brand": "ComputeInc", "ram": "32GB", "cpu": "OctaCore"}'),
(3, 'HOME-001', 'Smart LED Bulb', 19.9900, 5.0000, 500, '{"brand": "LightUp", "wattage": "10W"}');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount, order_notes) VALUES 
(1, 'COMPLETED', '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', 1249.9800, 100.0000, 15.0000, 1364.9800, 'Leave package at front door.'),
(2, 'PROCESSING', '456 Market St, San Francisco, CA 94105', '456 Market St, San Francisco, CA 94105', 999.9900, 85.0000, 10.0000, 1094.9900, 'Express delivery requested.'),
(3, 'PENDING', '789 Unter den Linden, Berlin, 10117', '789 Unter den Linden, Berlin, 10117', 269.9800, 53.9900, 25.0000, 348.9700, NULL);

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_sale_price, total_line_amount, item_status) VALUES 
(1, 2, 1, 249.9900, 249.9900, 'FULFILLED'),
(1, 3, 1, 999.9900, 999.9900, 'FULFILLED'),
(2, 1, 1, 999.9900, 999.9900, 'PROCESSING'),
(3, 2, 1, 249.9900, 249.9900, 'PENDING'),
(3, 4, 1, 19.9900, 19.9900, 'PENDING');

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, old_values, new_values) VALUES 
('migration_admin', 'INSERT', 'regions', 1, NULL, '{"region_code": "NA-EAST", "region_name": "North America East"}'),
('migration_admin', 'INSERT', 'products', 1, NULL, '{"sku": "PHONE-001", "product_name": "SuperPhone X"}')