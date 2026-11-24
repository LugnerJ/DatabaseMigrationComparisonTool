DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS discount_codes;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_staff BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE discount_codes (
    discount_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    discount_percent NUMERIC(5, 2) NOT NULL,
    active_from TIMESTAMP WITH TIME ZONE NOT NULL,
    active_to TIMESTAMP WITH TIME ZONE NOT NULL,
    max_uses INT NOT NULL DEFAULT 100,
    current_uses INT NOT NULL DEFAULT 0
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id BIGINT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    quantity_in_stock INT NOT NULL DEFAULT 0,
    category_id BIGINT REFERENCES categories(category_id),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES app_users(user_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_id BIGINT REFERENCES discount_codes(discount_id),
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'In Transit',
    last_updated TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity_changed INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    performed_by_user_id BIGINT REFERENCES app_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id),
    rating INT NOT NULL,
    review_text TEXT,
    is_approved BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products ADD COLUMN notes TEXT;
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);

INSERT INTO app_users (username, email, password_hash, first_name, last_name, is_active, is_staff)
VALUES
('admin_system', 'admin@system-migration.local', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'System', 'Administrator', TRUE, TRUE),
('manager_sales', 'sales@system-migration.local', 'f1c1d6f519541015bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'Sales', 'Manager', TRUE, TRUE),
('customer_john', 'john.doe@external.local', 'e2c2d6f519541015bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448b234', 'John', 'Doe', TRUE, FALSE);

INSERT INTO discount_codes (code, discount_percent, active_from, active_to, max_uses, current_uses)
VALUES
('WINTER20', 20.00, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '30 days', 500, 1),
('WELCOME10', 10.00, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP + INTERVAL '100 days', 1000, 5);

INSERT INTO categories (name, description, parent_category_id)
VALUES
('Consumer Electronics', 'Electronic gadgets, appliances, and smart devices', NULL);

INSERT INTO categories (name, description, parent_category_id)
VALUES
('Computers & Laptops', 'Desktop computers, high-performance laptops, and workstation hardware', 1),
('Smartphones & Tablets', 'Mobile devices, cellular phones, and general tablet hardware', 1);

INSERT INTO products (sku, name, description, price, compare_at_price, quantity_in_stock, category_id, is_published, notes)
VALUES
('HW-LAP-PRO16', 'Developer Workstation Pro 16', 'High-end developer laptop equipped with 64GB DDR5 memory and 2TB NVMe PCIe Gen4 SSD.', 2499.99, 2799.99, 75, 2, TRUE, 'Verify component availability before ordering new batches.'),
('HW-PHN-ULTRA12', 'Phonex Ultra 12', 'Flagship cellular device featuring 108MP camera array and custom ARM-based processor architecture.', 999.00, NULL, 150, 3, TRUE, 'Batteries sourced from vendor B.'),
('HW-TAB-LITE10', 'TabLite 10-Inch', 'Budget-friendly media tablet for everyday usage and remote schooling activities.', 299.50, 349.00, 300, 3, TRUE, 'Educational market target.');

INSERT INTO orders (user_id, order_status, total_amount, tax_amount, shipping_amount, discount_id, shipping_address, billing_address, ip_address)
VALUES
(3, 'Completed', 1218.49, 120.00, 19.50, 2, '123 Main Street, Metropolis, NY 10001', '123 Main Street, Metropolis, NY 10001', '192.168.1.105');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
VALUES
(1, 2, 1, 999.00, 99.90, 899.10),
(1, 3, 1, 299.50, 29.95, 269.55);

INSERT INTO shipping_details (order_id, carrier, tracking_number, estimated_delivery, actual_delivery, shipping_status)
VALUES
(1, 'GlobalExpress', 'GE-99882211-US', CURRENT_TIMESTAMP + INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'Delivered');

INSERT INTO inventory_logs (product_id, quantity_changed, reason, performed_by_user_id)
VALUES
(1, 75, 'Initial storage ingestion', 1),
(2, 150, 'Initial storage ingestion', 1),
(3, 300, 'Initial storage ingestion', 1);

INSERT INTO product_reviews (product_id, user_id, rating, review_text, is_approved)
VALUES
(2, 3, 5, 'Absolutely spectacular battery life and crisp display quality. Recommended developer device!', TRUE);

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, performed_by)
VALUES
('products', 'INSERT', 1, NULL, '{"sku": "HW-LAP-PRO16", "price": 2499.99, "quantity": 75}', 'admin_system');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_reporter;