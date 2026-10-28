DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    birth_date DATE,
    registration_status VARCHAR(20) DEFAULT 'PENDING' NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    preferences JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    unit_price NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions JSON,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'CREATED' NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    billing_address JSON NOT NULL,
    shipping_address JSON NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    quantity INTEGER DEFAULT 1 NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    payload JSON,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (name, description, is_active) 
VALUES 
    ('Electronics', 'Gadgets, devices, and electronic components for everyday use', TRUE),
    ('Books', 'Physical books, textbooks, novels, and educational literature', TRUE),
    ('Home & Kitchen', 'Appliances, cookware, decor, and furniture for residential spaces', TRUE),
    ('Apparel', 'Clothing, footwear, and fashion accessories for all seasons', TRUE),
    ('Sports & Outdoors', 'Equipment, gear, and clothing for outdoor activities and sports', TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, birth_date, registration_status, loyalty_points, preferences)
VALUES 
    ('John', 'Doe', 'john.doe@example.com', '+1-555-0192', '1985-04-12', 'ACTIVE', 150, '{"theme": "dark", "newsletter": true, "currency": "USD"}'),
    ('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0143', '1990-09-23', 'ACTIVE', 320, '{"theme": "light", "newsletter": false, "currency": "USD"}'),
    ('Alice', 'Johnson', 'alice.johnson@example.com', '+1-555-0188', '1982-12-05', 'PENDING', 10, '{"theme": "system", "newsletter": true, "currency": "EUR"}'),
    ('Bob', 'Brown', 'bob.brown@example.com', '+1-555-0177', '1995-07-19', 'ACTIVE', 85, '{"theme": "dark", "newsletter": true, "currency": "USD"}'),
    ('Charlie', 'Davis', 'charlie.davis@example.com', '+1-555-0165', '1988-03-30', 'SUSPENDED', 0, '{"theme": "light", "newsletter": false, "currency": "GBP"}');

INSERT INTO products (category_id, sku, title, summary, unit_price, stock_quantity, weight_grams, dimensions, is_discontinued)
VALUES 
    (1, 'ELEC-WRLS-001', 'Wireless Noise-Canceling Headphones', 'High fidelity over-ear headphones with active noise cancellation and 30-hour battery life.', 199.99, 45, 250.00, '{"length": 20, "width": 18, "height": 8}', FALSE),
    (1, 'ELEC-SMRT-002', 'Smart Watch Series 5', 'Advanced fitness tracker, heart rate monitor, and smartphone notification hub.', 299.50, 30, 45.50, '{"length": 4, "width": 4, "height": 1}', FALSE),
    (2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 'Comprehensive guide to database administration, performance tuning, and advanced SQL features.', 59.99, 120, 850.00, '{"length": 24, "width": 17, "height": 4}', FALSE),
    (3, 'HOME-COFF-003', 'Automatic Espresso Machine', 'Bean-to-cup coffee maker with integrated conical burr grinder and milk frother.', 499.00, 12, 7500.00, '{"length": 35, "width": 25, "height": 40}', FALSE),
    (4, 'APPA-JACK-004', 'Waterproof Rain Jacket', 'Breathable, windproof, and lightweight rain shell with sealed seams.', 89.95, 85, 400.00, '{"length": 30, "width": 20, "height": 5}', FALSE);

INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_amount, billing_address, shipping_address, placed_at)
VALUES 
    (1, 'DELIVERED', 259.98, 20.00, 10.00, '{"street": "123 Main St", "city": "New York", "zip": "10001"}', '{"street": "123 Main St", "city": "New York", "zip": "10001"}', CURRENT_TIMESTAMP - INTERVAL '5 days'),
    (2, 'PROCESSING', 359.49, 25.00, 15.00, '{"street": "456 Oak Rd", "city": "Boston", "zip": "02108"}', '{"street": "456 Oak Rd", "city": "Boston", "zip": "02108"}', CURRENT_TIMESTAMP - INTERVAL '2 days'),
    (3, 'SHIPPED', 59.99, 5.00, 5.00, '{"street": "789 Pine Ave", "city": "Chicago", "zip": "60601"}', '{"street": "789 Pine Ave", "city": "Chicago", "zip": "60601"}', CURRENT_TIMESTAMP - INTERVAL '1 day');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, tax_rate)
VALUES 
    (1, 1, 1, 199.99, 0.00, 0.0800),
    (1, 3, 1, 59.99, 0.00, 0.0800),
    (2, 2, 1, 299.50, 15.00, 0.0700),
    (2, 5, 1, 89.95, 0.00, 0.0700),
    (3, 3, 1, 59.99, 0.00, 0.0625);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, payload)
VALUES 
    ('system_migration', 'CREATE', 'categories', 1, '{"status": "success", "note": "Initial seeding"}'),
    ('system_migration', 'CREATE', 'customers', 1, '{"status": "success", "note": "Initial seeding"}'),
    ('system_migration', 'CREATE', 'products', 1, '{"status": "success", "note": "Initial seeding"}');