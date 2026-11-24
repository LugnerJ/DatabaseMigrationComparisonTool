DROP TABLE IF EXISTS app_migration_schema.inventory_logs;
DROP TABLE IF EXISTS app_migration_schema.order_items;
DROP TABLE IF EXISTS app_migration_schema.orders;
DROP TABLE IF EXISTS app_migration_schema.customer_profiles;
DROP TABLE IF EXISTS app_migration_schema.customers;
DROP TABLE IF EXISTS app_migration_schema.products;
DROP TABLE IF EXISTS app_migration_schema.categories;
DROP SCHEMA IF EXISTS app_migration_schema;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA app_migration_schema;

CREATE TABLE app_migration_schema.categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration_schema.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES app_migration_schema.categories(category_id),
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    discount_price NUMERIC(12, 4),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    is_virtual BOOLEAN DEFAULT FALSE,
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_positive_price CHECK (price >= 0.0000),
    CONSTRAINT check_discount_price CHECK (discount_price IS NULL OR discount_price <= price),
    CONSTRAINT check_stock_non_negative CHECK (quantity_in_stock >= 0)
);

CREATE TABLE app_migration_schema.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(50),
    metadata JSONB DEFAULT '{}'::jsonb,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration_schema.customer_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL UNIQUE REFERENCES app_migration_schema.customers(customer_id) ON DELETE CASCADE,
    date_of_birth DATE,
    gender VARCHAR(20),
    billing_street VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    shipping_street VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE app_migration_schema.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES app_migration_schema.customers(customer_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    subtotal NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    tax_rate NUMERIC(6, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    shipping_cost NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    currency VARCHAR(3) DEFAULT 'USD',
    ip_address_placeholder VARCHAR(45),
    payment_method VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_positive_subtotal CHECK (subtotal >= 0.0000),
    CONSTRAINT check_positive_tax CHECK (tax_amount >= 0.0000),
    CONSTRAINT check_positive_shipping CHECK (shipping_cost >= 0.0000),
    CONSTRAINT check_positive_total CHECK (total_amount >= 0.0000)
);

CREATE TABLE app_migration_schema.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_migration_schema.orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_migration_schema.products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000,
    total_price NUMERIC(12, 4) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_item_quantity CHECK (quantity > 0),
    CONSTRAINT check_item_unit_price CHECK (unit_price >= 0.0000),
    CONSTRAINT check_item_discount CHECK (discount_amount >= 0.0000 AND discount_amount <= (unit_price * quantity)),
    CONSTRAINT check_item_total CHECK (total_price >= 0.0000)
);

CREATE TABLE app_migration_schema.inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES app_migration_schema.products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    old_quantity INTEGER NOT NULL,
    new_quantity INTEGER NOT NULL,
    reference_id VARCHAR(100),
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE app_migration_schema.products ADD COLUMN internal_notes TEXT;
ALTER TABLE app_migration_schema.products ADD COLUMN package_weight_grams INTEGER;
ALTER TABLE app_migration_schema.customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE app_migration_schema.orders ADD COLUMN estimated_delivery DATE;

ALTER TABLE app_migration_schema.products DROP COLUMN internal_notes;

INSERT INTO app_migration_schema.categories (name, description) VALUES
('Electronics', 'Advanced electronic equipment, smart consumer gadgets, and computer hardware accessories.'),
('Home & Office', 'Premium furniture, lighting solutions, organizational tools, and decor for home or workspace.'),
('Fitness & Outdoors', 'High-performance sporting goods, outdoor survival gear, and athletic apparel.');

INSERT INTO app_migration_schema.products (category_id, sku, name, slug, description, price, discount_price, quantity_in_stock, attributes)
SELECT
    c.category_id,
    'PROD-' || UPPER(LEFT(c.name, 3)) || '-00' || CASE WHEN c.name = 'Electronics' THEN '1' WHEN c.name = 'Home & Office' THEN '2' ELSE '3' END,
    CASE WHEN c.name = 'Electronics' THEN 'Smart Watch v5' WHEN c.name = 'Home & Office' THEN 'Standing Desk Pro' ELSE 'Premium Yoga Block' END,
    CASE WHEN c.name = 'Electronics' THEN 'smart-watch-v5' WHEN c.name = 'Home & Office' THEN 'standing-desk-pro' ELSE 'premium-yoga-block' END,
    'High quality ' || LOWER(c.name) || ' product designed for modern lifestyle needs.',
    CASE WHEN c.name = 'Electronics' THEN 299.9900 WHEN c.name = 'Home & Office' THEN 499.5000 ELSE 19.9900 END,
    CASE WHEN c.name = 'Electronics' THEN 249.9900 WHEN c.name = 'Home & Office' THEN NULL ELSE 17.9900 END,
    CASE WHEN c.name = 'Electronics' THEN 80 WHEN c.name = 'Home & Office' THEN 25 ELSE 500 END,
    CASE 
        WHEN c.name = 'Electronics' THEN '{"color": "space-gray", "connectivity": "LTE"}'::jsonb 
        WHEN c.name = 'Home & Office' THEN '{"material": "Bamboo", "motor_type": "Dual"}'::jsonb 
        ELSE '{"material": "EVA Foam", "color": "purple"}'::jsonb 
    END
FROM app_migration_schema.categories c;

INSERT INTO app_migration_schema.customers (email, first_name, last_name, phone, metadata, is_verified) VALUES
('jane.doe@example.com', 'Jane', 'Doe', '+15550100200', '{"source": "organic", "segment": "premium"}'::jsonb, TRUE),
('john.smith@example.com', 'John', 'Smith', '+15550200300', '{"source": "referral", "segment": "standard"}'::jsonb, FALSE),
('admin.test@example.com', 'Admin', 'Test', NULL, '{"source": "system", "segment": "internal"}'::jsonb, TRUE);

INSERT INTO app_migration_schema.customer_profiles (customer_id, date_of_birth, gender, billing_street, billing_city, billing_state, billing_postal_code, billing_country, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country)
SELECT
    customer_id,
    CASE WHEN email = 'jane.doe@example.com' THEN '1990-05-15'::date ELSE '1985-11-23'::date END,
    CASE WHEN email = 'jane.doe@example.com' THEN 'Female' ELSE 'Male' END,
    '123 Main St', 'Metropolis', 'NY', '10001', 'United States',
    '123 Main St', 'Metropolis', 'NY', '10001', 'United States'
FROM app_migration_schema.customers
WHERE email != 'admin.test@example.com';

INSERT INTO app_migration_schema.orders (customer_id, order_number, status, subtotal, tax_rate, tax_amount, shipping_cost, total_amount, currency, ip_address_placeholder, payment_method, notes)
SELECT
    customer_id,
    'ORD-' || UPPER(SUBSTRING(email FROM 1 FOR 4)) || '-' || CAST(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP) AS BIGINT),
    'completed',
    249.9900,
    0.0825,
    20.6241,
    15.0000,
    285.6141,
    'USD',
    '192.168.1.100',
    'Credit Card',
    'Deliver to reception desk.'
FROM app_migration_schema.customers
WHERE email = 'jane.doe@example.com';

INSERT INTO app_migration_schema.order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    COALESCE(p.price - p.discount_price, 0.0000),
    COALESCE(p.discount_price, p.price)
FROM app_migration_schema.orders o
CROSS JOIN app_migration_schema.products p
WHERE o.order_number LIKE 'ORD-JANE%' AND p.sku = 'PROD-ELE-001';

INSERT INTO app_migration_schema.inventory_logs (product_id, transaction_type, quantity_changed, old_quantity, new_quantity, reference_id, notes)
SELECT
    product_id,
    'sales_deduction',
    -1,
    quantity_in_stock + 1,
    quantity_in_stock,
    'ORD-JANE-001',
    'Fulfillment for order code ORD-JANE'
FROM app_migration_schema.products
WHERE sku = 'PROD-ELE-001';

GRANT USAGE ON SCHEMA app_migration_schema TO migration_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app_migration_schema TO migration_readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_migration_schema TO migration_readonly_user;

GRANT USAGE ON SCHEMA app_migration_schema TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_migration_schema TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_migration_schema TO migration_readwrite_user;

GRANT ALL PRIVILEGES ON SCHEMA app_migration_schema TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_migration_schema TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_migration_schema TO migration_admin_user;