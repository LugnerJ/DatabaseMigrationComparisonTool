DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS tenants;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    max_users INTEGER DEFAULT 10 NOT NULL,
    monthly_budget NUMERIC(15, 4) DEFAULT 1000.0000 NOT NULL,
    settings JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_max_users CHECK (max_users > 0),
    CONSTRAINT chk_monthly_budget CHECK (monthly_budget >= 0.0000)
);

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    is_locked BOOLEAN DEFAULT FALSE NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    password_changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_failed_attempts CHECK (failed_login_attempts >= 0),
    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price_amount NUMERIC(12, 4) NOT NULL,
    price_currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    cost_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    inventory_count INTEGER DEFAULT 0 NOT NULL,
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_price_positive CHECK (price_amount >= 0.0000),
    CONSTRAINT chk_cost_positive CHECK (cost_amount >= 0.0000),
    CONSTRAINT chk_inventory_positive CHECK (inventory_count >= 0),
    CONSTRAINT chk_weight_positive CHECK (weight_kg >= 0.000),
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    order_status VARCHAR(50) DEFAULT 'draft' NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    payment_method VARCHAR(50),
    billing_address TEXT,
    shipping_address TEXT,
    shipped_at TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_order_total CHECK (total_amount >= 0.0000),
    CONSTRAINT chk_order_tax CHECK (tax_amount >= 0.0000),
    CONSTRAINT chk_order_shipping CHECK (shipping_amount >= 0.0000)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate NUMERIC(6, 4) DEFAULT 0.0800 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_item_discount CHECK (discount_amount >= 0.0000),
    CONSTRAINT chk_item_tax_rate CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000)
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id INTEGER,
    account_id BIGINT,
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE tenants ADD COLUMN loyalty_program_enabled BOOLEAN DEFAULT FALSE NOT NULL;
ALTER TABLE tenants ADD COLUMN tier_level VARCHAR(50) DEFAULT 'standard' NOT NULL;

ALTER TABLE accounts ADD COLUMN recovery_token VARCHAR(255);
ALTER TABLE accounts ADD COLUMN recovery_token_expires_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE NOT NULL;

CREATE INDEX idx_accounts_tenant_email ON accounts (tenant_id, email);
CREATE INDEX idx_products_tenant_sku ON products (tenant_id, sku);
CREATE INDEX idx_orders_tenant_account ON orders (tenant_id, account_id);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_audit_logs_lookup ON audit_logs (tenant_id, table_name, record_id);
CREATE INDEX idx_orders_status ON orders (order_status);

WITH inserted_tenants AS (
    INSERT INTO tenants (tenant_name, subdomain, max_users, monthly_budget, settings)
    VALUES 
    ('Global Syndicate', 'global', 50, 25000.0000, '{"billing_plan": "enterprise", "features": {"api_access": true, "multi_currency": true}}'::jsonb),
    ('Nexus Retail', 'nexus', 15, 5000.0000, '{"billing_plan": "pro", "features": {"api_access": true, "multi_currency": false}}'::jsonb),
    ('Solitary Crafter', 'craft', 2, 500.0000, '{"billing_plan": "free", "features": {"api_access": false, "multi_currency": false}}'::jsonb)
    RETURNING tenant_id, tenant_name
),
inserted_accounts AS (
    INSERT INTO accounts (tenant_id, username, email, password_hash, first_name, last_name)
    SELECT 
        t.tenant_id,
        lower(replace(t.tenant_name, ' ', '_')) || '_admin',
        lower(replace(t.tenant_name, ' ', '_')) || '_admin@example.com',
        'hashed_password_here_iAmAHighlySecure!Password!1',
        'Admin_' || t.tenant_name,
        'User'
    FROM inserted_tenants t
    RETURNING account_id, tenant_id, username
),
inserted_products AS (
    INSERT INTO products (tenant_id, sku, product_name, price_amount, price_currency, cost_amount, inventory_count, weight_kg)
    SELECT 
        t.tenant_id,
        'SKU-' || upper(substring(t.tenant_name from 1 for 3)) || '-PROD-01',
        t.tenant_name || ' Premium Widget',
        CASE 
            WHEN t.tenant_name = 'Global Syndicate' THEN 999.9900
            WHEN t.tenant_name = 'Nexus Retail' THEN 149.5000
            ELSE 19.9900
        END,
        'USD',
        CASE 
            WHEN t.tenant_name = 'Global Syndicate' THEN 450.0000
            WHEN t.tenant_name = 'Nexus Retail' THEN 60.0000
            ELSE 5.5000
        END,
        250,
        1.250
    FROM inserted_tenants t
    RETURNING product_id, tenant_id, price_amount
),
inserted_orders AS (
    INSERT INTO orders (tenant_id, account_id, order_status, total_amount, tax_amount, shipping_amount, currency, billing_address, shipping_address)
    SELECT 
        ia.tenant_id,
        ia.account_id,
        'pending',
        (ip.price_amount * 3) + ((ip.price_amount * 3) * 0.08) + 12.5000,
        (ip.price_amount * 3) * 0.08,
        12.5000,
        'USD',
        '123 Main Street, Suite ' || ia.tenant_id || ', Metropolis',
        '123 Main Street, Suite ' || ia.tenant_id || ', Metropolis'
    FROM inserted_accounts ia
    JOIN inserted_products ip ON ia.tenant_id = ip.tenant_id
    RETURNING order_id, tenant_id, total_amount
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate)
SELECT 
    io.order_id,
    ip.product_id,
    3,
    ip.price_amount,
    0.0000,
    0.0800
FROM inserted_orders io
JOIN products ip ON io.tenant_id = ip.tenant_id;

UPDATE orders o
SET 
    total_amount = COALESCE(
        (SELECT SUM((oi.quantity * oi.unit_price) - oi.discount_amount + ((oi.quantity * oi.unit_price - oi.discount_amount) * oi.tax_rate))
         FROM order_items oi 
         WHERE oi.order_id = o.order_id), 0.0000
    ) + o.shipping_amount,
    tax_amount = COALESCE(
        (SELECT SUM((oi.quantity * oi.unit_price - oi.discount_amount) * oi.tax_rate)
         FROM order_items oi 
         WHERE oi.order_id = o.order_id), 0.0000
    ),
    updated_at = CURRENT_TIMESTAMP
WHERE o.order_status = 'pending';

INSERT INTO audit_logs (tenant_id, account_id, action_type, table_name, record_id, old_values, new_values, ip_address, user_agent)
SELECT 
    o.tenant_id,
    o.account_id,
    'ORDER_RECALCULATED_AND_INITIALIZED',
    'orders',
    o.order_id,
    '{}'::jsonb,
    ('{"total_amount": ' || o.total_amount || ', "tax_amount": ' || o.tax_amount || ', "shipping_amount": ' || o.shipping_amount || '}')::jsonb,
    '127.0.0.1',
    'Mozilla/5.0 (SQL Migration Engine)'
FROM orders o;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;