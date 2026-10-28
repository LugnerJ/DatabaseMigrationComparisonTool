DROP VIEW IF EXISTS tenant_sales_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_account;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS tenants;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporting;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id UUID PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC'),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC')
);

CREATE TABLE users_account (
    user_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(tenant_id),
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role_name VARCHAR(50) DEFAULT 'customer',
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITHOUT TIME ZONE,
    is_locked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC'),
    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE user_profiles (
    profile_id UUID PRIMARY KEY,
    user_id UUID UNIQUE NOT NULL REFERENCES users_account(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    birth_date DATE,
    metadata JSON
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(tenant_id),
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price_cents INTEGER NOT NULL,
    tax_rate DECIMAL(5,4) DEFAULT 0.0000,
    compare_at_price_cents INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_grams INTEGER DEFAULT 0,
    dimensions_json JSON,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC'),
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(tenant_id),
    customer_user_id UUID NOT NULL REFERENCES users_account(user_id),
    order_number VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending',
    currency VARCHAR(3) DEFAULT 'USD',
    total_tax_cents INTEGER DEFAULT 0,
    total_shipping_cents INTEGER DEFAULT 0,
    total_discount_cents INTEGER DEFAULT 0,
    total_payable_cents INTEGER DEFAULT 0,
    shipping_address_json JSON,
    billing_address_json JSON,
    placed_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC'),
    CONSTRAINT uq_tenant_order_number UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_cents INTEGER NOT NULL,
    unit_tax_cents INTEGER NOT NULL,
    discount_cents INTEGER DEFAULT 0,
    net_price_cents INTEGER NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'unfulfilled'
);

CREATE TABLE inventory_transactions (
    transaction_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(tenant_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reference_id UUID,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC')
);

CREATE TABLE payment_transactions (
    payment_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL REFERENCES tenants(tenant_id),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    gateway_name VARCHAR(100) NOT NULL,
    gateway_transaction_id VARCHAR(255),
    amount_cents INTEGER NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    error_code VARCHAR(100),
    error_message TEXT,
    raw_response JSON,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC')
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    tenant_id UUID,
    user_id UUID,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id UUID,
    old_values JSON,
    new_values JSON,
    client_ip VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC')
);

CREATE INDEX idx_users_tenant ON users_account(tenant_id);
CREATE INDEX idx_products_tenant ON products(tenant_id);
CREATE INDEX idx_orders_tenant ON orders(tenant_id);
CREATE INDEX idx_orders_customer ON orders(customer_user_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_inventory_product ON inventory_transactions(product_id);
CREATE INDEX idx_payments_order ON payment_transactions(order_id);
CREATE INDEX idx_audit_tenant_action ON audit_logs(tenant_id, action);

INSERT INTO tenants (tenant_id, company_name, subdomain, is_active, created_at, updated_at)
VALUES (
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    UPPER('Enterprise Corp') || ' ' || COALESCE(NULL, 'Inc.'),
    LOWER('enterprise' || '-' || 'corp'),
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '30 days',
    CURRENT_TIMESTAMP - INTERVAL '29 days' + INTERVAL '4 hours'
);

INSERT INTO tenants (tenant_id, company_name, subdomain, is_active, created_at, updated_at)
VALUES (
    CAST('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22' AS UUID),
    INITCAP('acme global solutions'),
    'acme-global',
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '15 days',
    CURRENT_TIMESTAMP
);

INSERT INTO users_account (user_id, tenant_id, email, password_hash, role_name, failed_login_attempts, last_login_at, is_locked, created_at)
VALUES (
    CAST('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    'admin@' || LOWER('enterprise' || '-' || 'corp.com'),
    MD5('supersecretpassword_admin'),
    'administrator',
    0,
    CURRENT_TIMESTAMP - INTERVAL '2 hours',
    FALSE,
    CURRENT_TIMESTAMP - INTERVAL '29 days'
);

INSERT INTO users_account (user_id, tenant_id, email, password_hash, role_name, failed_login_attempts, last_login_at, is_locked, created_at)
VALUES (
    CAST('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    'john.doe@' || LOWER('enterprise' || '-' || 'corp.com'),
    MD5('johnspassword_secure'),
    'customer',
    1 + 1 - 1,
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    FALSE,
    CURRENT_TIMESTAMP - INTERVAL '25 days'
);

INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, phone_number, address_line1, address_line2, city, state, postal_code, country_code, birth_date, metadata)
VALUES (
    CAST('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a55' AS UUID),
    CAST('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44' AS UUID),
    'John',
    'Doe',
    '+1-' || '555' || '-' || '0199',
    '123 Main' || ' St',
    'Suite ' || CAST(100 + 50 AS VARCHAR),
    'New York',
    'NY',
    '10001',
    'US',
    CAST('1985-05-15' AS DATE),
    CAST('{"tags": ["premium", "early_adopter"], "preferences": {"newsletter": true}}' AS JSON)
);

INSERT INTO products (product_id, tenant_id, sku, name, description, price_cents, tax_rate, compare_at_price_cents, is_discontinued, weight_grams, dimensions_json, created_at)
VALUES (
    CAST('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    'PROD-WIDGET-001',
    'Super Deluxe Widget',
    'The ultimate widget ' || 'for ' || 'all your enterprise needs.',
    9900 + 99,
    0.0825,
    12000,
    FALSE,
    500,
    CAST('{"length": 10, "width": 5, "height": 2}' AS JSON),
    CURRENT_TIMESTAMP - INTERVAL '20 days'
);

INSERT INTO products (product_id, tenant_id, sku, name, description, price_cents, tax_rate, compare_at_price_cents, is_discontinued, weight_grams, dimensions_json, created_at)
VALUES (
    CAST('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a77' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    'PROD-GADGET-999',
    'Eco-Friendly Gadget v2',
    'Green technology ' || 'at ' || 'its finest.',
    CAST(ROUND(149.99 * 100) AS INTEGER),
    0.0000,
    NULL,
    FALSE,
    1200,
    CAST('{"length": 15, "width": 15, "height": 10}' AS JSON),
    CURRENT_TIMESTAMP - INTERVAL '10 days'
);

INSERT INTO orders (order_id, tenant_id, customer_user_id, order_number, order_status, currency, total_tax_cents, total_shipping_cents, total_discount_cents, total_payable_cents, shipping_address_json, billing_address_json, placed_at, created_at)
VALUES (
    CAST('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a88' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    CAST('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44' AS UUID),
    'ORD-' || CAST(EXTRACT(YEAR FROM CURRENT_TIMESTAMP) AS VARCHAR) || '-0001',
    'completed',
    'USD',
    CAST(ROUND(9999 * 0.0825) AS INTEGER),
    500,
    0,
    9999 + CAST(ROUND(9999 * 0.0825) AS INTEGER) + 500,
    CAST('{"street": "123 Main St", "city": "New York", "zip": "10001"}' AS JSON),
    CAST('{"street": "123 Main St", "city": "New York", "zip": "10001"}' AS JSON),
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    CURRENT_TIMESTAMP - INTERVAL '2 days'
);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price_cents, unit_tax_cents, discount_cents, net_price_cents, fulfillment_status)
VALUES (
    CAST('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a99' AS UUID),
    CAST('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a88' AS UUID),
    CAST('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66' AS UUID),
    1,
    9999,
    CAST(ROUND(9999 * 0.0825) AS INTEGER),
    0,
    9999,
    'fulfilled'
);

INSERT INTO inventory_transactions (transaction_id, tenant_id, product_id, quantity_change, transaction_type, reference_id, notes, created_at)
VALUES (
    CAST('20eebc99-9c0b-4ef8-bb6d-6bb9bd380b11' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    CAST('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66' AS UUID),
    100,
    'restock',
    NULL,
    'Initial bulk restock for ' || 'Q1 sales',
    CURRENT_TIMESTAMP - INTERVAL '19 days'
);

INSERT INTO inventory_transactions (transaction_id, tenant_id, product_id, quantity_change, transaction_type, reference_id, notes, created_at)
VALUES (
    CAST('20eebc99-9c0b-4ef8-bb6d-6bb9bd380b22' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    CAST('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66' AS UUID),
    -1,
    'sale',
    CAST('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a88' AS UUID),
    'Deducted after order placed',
    CURRENT_TIMESTAMP - INTERVAL '2 days'
);

INSERT INTO payment_transactions (payment_id, tenant_id, order_id, gateway_name, gateway_transaction_id, amount_cents, payment_status, error_code, error_message, raw_response, created_at)
VALUES (
    CAST('30eebc99-9c0b-4ef8-bb6d-6bb9bd380c11' AS UUID),
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    CAST('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a88' AS UUID),
    'stripe',
    'ch_' || MD5(RANDOM()::TEXT),
    10500 + 825,
    'captured',
    NULL,
    NULL,
    CAST('{"charge_id": "ch_123", "card_brand": "Visa", "funding": "credit"}' AS JSON),
    CURRENT_TIMESTAMP - INTERVAL '2 days'
);

INSERT INTO audit_logs (tenant_id, user_id, action, table_name, record_id, old_values, new_values, client_ip, user_agent, created_at)
VALUES (
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    CAST('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33' AS UUID),
    'CREATE_TENANT',
    'tenants',
    CAST('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11' AS UUID),
    NULL,
    CAST('{"subdomain": "enterprise-corp"}' AS JSON),
    '192.168.1.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    CURRENT_TIMESTAMP - INTERVAL '30 days'
);

CREATE OR REPLACE VIEW tenant_sales_summary AS
SELECT
    t.tenant_id,
    t.company_name,
    t.subdomain,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_payable_cents), 0) AS gross_revenue_cents,
    COALESCE(SUM(o.total_tax_cents), 0) AS total_taxes_collected_cents,
    COALESCE(SUM(o.total_shipping_cents), 0) AS total_shipping_revenue_cents,
    COALESCE(SUM(o.total_discount_cents), 0) AS total_discounts_given_cents,
    (COALESCE(SUM(o.total_payable_cents), 0) - COALESCE(SUM(o.total_tax_cents), 0) - COALESCE(SUM(o.total_shipping_cents), 0)) AS net_merchandise_revenue_cents,
    CASE
        WHEN COUNT(DISTINCT o.order_id) > 0 THEN
            CAST(ROUND(COALESCE(SUM(o.total_payable_cents), 0) / COUNT(DISTINCT o.order_id)) AS INTEGER)
        ELSE 0
    END AS average_order_value_cents
FROM tenants t
LEFT JOIN orders o ON t.tenant_id = o.tenant_id AND o.order_status = 'completed'
GROUP BY t.tenant_id, t.company_name, t.subdomain;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporting;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;

ALTER TABLE products ADD COLUMN last_inventory_check_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (NOW() AT TIME ZONE 'UTC');

UPDATE products 
SET last_inventory_check_at = CURRENT_TIMESTAMP - INTERVAL '1 day'
WHERE sku = 'PROD-WIDGET-001';