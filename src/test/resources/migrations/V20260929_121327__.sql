DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS tenants;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_tenant_customer_email UNIQUE (tenant_id, email)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    recorded_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    order_id INTEGER UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(50) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(255),
    payment_status VARCHAR(50) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    processed_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    payload_before TEXT,
    payload_after TEXT,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);

INSERT INTO tenants (tenant_name, subdomain, is_active)
VALUES
('Global Retail Group Corp', 'globalretail', true),
('Tech Discounter Enterprise', 'techdisc', true),
('Local Artisan Craft Shop', 'localartisan', true);

INSERT INTO categories (tenant_id, category_name, category_description, display_order)
VALUES
(1, 'Electronics Division', 'High-end general electronic consumer products and devices', 10),
(1, 'Mobile Communication', 'Smartphones, wearables, and accompanying cellular accessories', 20),
(2, 'Computer Hardware Components', 'Enterprise and consumer processors, graphics systems, memory', 5),
(3, 'Handcrafted Goods', 'Bespoke hand-made decorative and functional legacy merchandise', 1);

UPDATE categories
SET parent_category_id = (SELECT category_id FROM categories WHERE category_name = 'Electronics Division' LIMIT 1)
WHERE category_name = 'Mobile Communication';

INSERT INTO products (tenant_id, category_id, sku, product_name, product_description, unit_price, compare_at_price, weight_kg, internal_notes)
VALUES
(
    1,
    (SELECT category_id FROM categories WHERE category_name = 'Mobile Communication' LIMIT 1),
    'PHN-12-PRO-BLK',
    'Phonex 12 Pro Max - Obsidian Black',
    'Top of the line modern cellular device' || ' with 5G hardware interface and triple optic arrays.',
    (899.99 + (24.99 * 4) - 0.01),
    ((899.99 + (24.99 * 4)) * 1.15),
    0.228,
    'Flagship margins set to ' || TO_CHAR((1.15 * 100), '999') || '% of initial valuation matrix.'
),
(
    2,
    (SELECT category_id FROM categories WHERE category_name = 'Computer Hardware Components' LIMIT 1),
    'CPU-OCTA-5GZ',
    'Octa-Core Processing Unit 5.0 GHz',
    'Superthreaded processing silicon block' || ' tailored for extreme multithreading compute operations.',
    (450.00 * 0.90),
    450.00,
    0.045,
    'Clearance item based on next gen silicon release scheduled next fiscal quarter.'
);

INSERT INTO customers (tenant_id, first_name, last_name, email, phone, date_of_birth, is_verified, middle_name)
VALUES
(
    1,
    'Alexander',
    'Hamilton',
    'a.hamilton@' || 'foundingfathers.org',
    '+117765551234',
    '1755-01-11',
    true,
    'Treasury'
),
(
    1,
    'Elizabeth',
    'Schuyler',
    'e.schuyler@' || 'historicalheritage.com',
    '+117765555678',
    '1757-08-09',
    true,
    NULL
);

INSERT INTO orders (tenant_id, customer_id, order_status, total_amount, tax_amount, shipping_amount, currency, promo_code)
VALUES
(
    1,
    (SELECT customer_id FROM customers WHERE email = 'a.hamilton@foundingfathers.org' LIMIT 1),
    'COMPLETED',
    (999.95 * 1.08) + 15.00,
    (999.95 * 0.08),
    15.00,
    'USD',
    'FOUNDER10'
);

INSERT INTO order_items (tenant_id, order_id, product_id, quantity, unit_price, discount_amount)
VALUES
(
    1,
    (SELECT order_id FROM orders WHERE total_amount = ((999.95 * 1.08) + 15.00) LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PHN-12-PRO-BLK' LIMIT 1),
    1,
    999.95,
    0.00
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reader;