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
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL DEFAULT 'United States',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    loyalty_tier VARCHAR(20) NOT NULL DEFAULT 'Bronze',
    credit_score INTEGER,
    preferences JSON,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    registration_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_loyalty CHECK (loyalty_tier IN ('Bronze', 'Silver', 'Gold', 'Platinum', 'Diamond'))
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    meta_data JSON
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_total NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    grand_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50) NOT NULL,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'Unfulfilled'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    old_data JSON,
    new_data JSON,
    logged_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_logs TO app_user;
GRANT SELECT ON TABLE products TO app_user;
GRANT SELECT ON TABLE categories TO app_user;
GRANT SELECT ON TABLE regions TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON TABLE customers TO data_analyst;
GRANT SELECT ON TABLE orders TO data_analyst;
GRANT SELECT ON TABLE order_items TO data_analyst;
GRANT SELECT ON TABLE products TO data_analyst;
GRANT SELECT ON TABLE categories TO data_analyst;
GRANT SELECT ON TABLE regions TO data_analyst;
GRANT SELECT ON TABLE audit_logs TO data_analyst;

INSERT INTO regions (region_code, region_name, country_name) VALUES 
('NA-EAST', 'North America East', 'United States'),
('NA-WEST', 'North America West', 'United States'),
('EU-CENTRAL', 'Europe Central', 'Germany'),
('APAC-SE', 'Asia Pacific Southeast', 'Singapore');

INSERT INTO categories (category_name, category_description, display_order) VALUES 
('Electronics', 'Electronic devices and accessories', 1),
('Computers', 'Desktops, laptops and components', 2),
('Office Supplies', 'Paper, pens, desks and chairs', 3);

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, cost_price, units_in_stock) VALUES 
(1, 'ELEC-001', 'Wireless Noise-Canceling Headphones', 'Over-ear Bluetooth headphones with active noise cancellation', 299.99, 150.00, 100),
(1, 'ELEC-002', 'Ultra HD 4K Action Camera', 'Waterproof sports camera with 60fps 4K recording', 199.99, 90.00, 75),
(2, 'COMP-001', 'Mechanical Gaming Keyboard', 'RGB backlit mechanical keyboard with tactile switches', 129.99, 55.00, 150),
(2, 'COMP-002', 'Ergonomic Wireless Mouse', 'High-precision wireless mouse with adjustable DPI', 49.99, 20.00, 200),
(3, 'OFF-001', 'Standing Desk Converter', 'Height-adjustable desktop workstation riser', 249.99, 110.00, 40);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, date_of_birth, account_balance, loyalty_tier, credit_score, is_verified) VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '+1-555-0199', '1985-06-15', 150.00, 'Silver', 720, TRUE),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '+1-555-0188', '1990-11-22', 450.50, 'Gold', 780, TRUE),
(3, 'Hans', 'Mueller', 'hans.mueller@example.de', '+49-30-123456', '1978-03-05', 1200.00, 'Platinum', 810, TRUE),
(4, 'Mei', 'Ling', 'mei.ling@example.sg', '+65-6123-4567', '1995-09-12', 0.00, 'Bronze', 650, FALSE);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, tax_amount, discount_total, grand_total, payment_method) VALUES 
(1, 'Completed', '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', 15.00, 25.50, 0.00, 340.49, 'Credit Card'),
(2, 'Processing', '456 Market St, San Francisco, CA 94105', '456 Market St, San Francisco, CA 94105', 10.00, 11.25, 5.00, 186.24, 'PayPal'),
(3, 'Shipped', 'Hauptstrasse 10, Berlin 10115', 'Hauptstrasse 10, Berlin 10115', 25.00, 47.50, 20.00, 352.49, 'Bank Transfer');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price, fulfillment_status) VALUES 
(1, 1, 1, 299.99, 0.00, 299.99, 'Fulfilled'),
(2, 3, 1, 129.99, 5.00, 124.99, 'Processing'),
(2, 4, 1, 49.99, 0.00, 49.99, 'Processing'),
(3, 2, 1, 199.99, 10.00, 189.99, 'Shipped'),
(3, 4, 2, 49.99, 5.00, 94.98, 'Shipped');

INSERT INTO audit_logs (table_name, operation_type, record_id, performed_by, new_data) VALUES 
('regions', 'INSERT', 1, 'migration_admin', '{"region_code": "NA-EAST", "region_name": "North America East"}'),
('products', 'INSERT', 1, 'migration_admin', '{"sku": "ELEC-001", "product_name": "Wireless Noise-Canceling Headphones"}'),
('customers', 'INSERT', 1, 'migration_admin', '{"email": "john.doe@example.com", "loyalty_tier": "Silver"}')