DROP TABLE IF EXISTS organization_reports;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_readonly;
DROP USER IF EXISTS erp_app;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSONB,
    CONSTRAINT chk_org_name_length CHECK (char_length(name) >= 3)
);

CREATE TABLE app_users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'user',
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_failed_attempts CHECK (failed_login_attempts >= 0)
);

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price_cents INTEGER NOT NULL,
    compare_at_price_cents INTEGER,
    currency VARCHAR(3) DEFAULT 'USD',
    inventory_quantity INTEGER DEFAULT 0,
    is_published BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_price_positive CHECK (price_cents >= 0),
    CONSTRAINT chk_compare_price CHECK (compare_at_price_cents IS NULL OR compare_at_price_cents >= price_cents),
    CONSTRAINT chk_sku_upper CHECK (sku = upper(sku)),
    CONSTRAINT uq_org_sku UNIQUE (organization_id, sku)
);

CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES app_users(id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'draft',
    total_price_cents INTEGER NOT NULL DEFAULT 0,
    tax_cents INTEGER NOT NULL DEFAULT 0,
    shipping_cents INTEGER NOT NULL DEFAULT 0,
    billing_address TEXT,
    shipping_address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_total_price_positive CHECK (total_price_cents >= 0),
    CONSTRAINT chk_status_values CHECK (status IN ('draft', 'pending', 'paid', 'fulfilled', 'cancelled'))
);

CREATE TABLE order_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_cents INTEGER NOT NULL,
    total_price_cents INTEGER NOT NULL,
    discount_cents INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price_cents >= 0),
    CONSTRAINT chk_total_item_price CHECK (total_price_cents = (quantity * unit_price_cents) - discount_cents)
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id UUID REFERENCES app_users(id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    report_type VARCHAR(100) NOT NULL,
    report_data JSONB NOT NULL,
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE organizations ADD COLUMN legacy_id VARCHAR(100);
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);

INSERT INTO organizations (name, tax_id, is_active, metadata)
VALUES
('Acme Corp', 'TX-998811-A', TRUE, '{"industry": "Manufacturing", "tier": "Enterprise"}'::jsonb),
('Globex Corporation', 'TX-112233-B', TRUE, '{"industry": "Energy", "tier": "Enterprise"}'::jsonb),
('Initech LLC', 'TX-445566-C', TRUE, '{"industry": "Software", "tier": "Standard"}'::jsonb);

INSERT INTO app_users (organization_id, first_name, last_name, email, password_hash, role)
SELECT
    id,
    split_part(name, ' ', 1) || 'Admin',
    'Superuser',
    lower(split_part(name, ' ', 1)) || '.admin@' || replace(lower(name), ' ', '') || '.com',
    encode(sha256('iAmAHighlySecure!Password!1'::bytea), 'hex'),
    'admin'
FROM organizations;

INSERT INTO products (organization_id, sku, name, description, price_cents, compare_at_price_cents, inventory_quantity, is_published)
SELECT
    id,
    upper(substring(name from 1 for 3)) || '-PROD-' || i,
    'Product Widget ' || i,
    'High-quality ' || lower(name) || ' widget version ' || (i * 1.5)::text,
    (i * 1000) + 199,
    CASE WHEN i % 2 = 0 THEN (i * 1200) + 499 ELSE NULL END,
    (100 * i) - (i * 7),
    TRUE
FROM organizations, generate_series(1, 5) AS i;

INSERT INTO orders (organization_id, user_id, order_number, status, total_price_cents, tax_cents, shipping_cents, billing_address, shipping_address)
SELECT
    u.organization_id,
    u.id,
    'ORD-' || upper(substring(o.name from 1 for 3)) || '-' || to_char(CURRENT_TIMESTAMP, 'YYYYMMDD') || '-' || substring(u.id::text from 1 for 4),
    'pending',
    0,
    0,
    500,
    '123 Corporate Way, ' || o.name || ' District',
    '123 Corporate Way, ' || o.name || ' District'
FROM app_users u
JOIN organizations o ON u.organization_id = o.id;

INSERT INTO order_items (order_id, product_id, quantity, unit_price_cents, total_price_cents, discount_cents)
SELECT
    o.id,
    p.id,
    2,
    p.price_cents,
    (2 * p.price_cents) - 100,
    100
FROM orders o
JOIN products p ON o.organization_id = p.organization_id
WHERE p.sku LIKE '%-PROD-1' OR p.sku LIKE '%-PROD-3';

UPDATE orders
SET
    total_price_cents = item_summary.subtotal + orders.shipping_cents + (item_summary.subtotal * 0.08)::integer,
    tax_cents = (item_summary.subtotal * 0.08)::integer,
    updated_at = CURRENT_TIMESTAMP
FROM (
    SELECT order_id, sum(total_price_cents) AS subtotal
    FROM order_items
    GROUP BY order_id
) AS item_summary
WHERE orders.id = item_summary.order_id;

INSERT INTO audit_logs (actor_id, action, target_table, target_id, old_values, new_values, ip_address, user_agent)
SELECT
    u.id,
    'ORDER_CREATION',
    'orders',
    o.id,
    '{}'::jsonb,
    CAST(
        '{"order_id": "' || COALESCE(o.id::text, '') ||
        '", "order_number": "' || COALESCE(o.order_number, '') ||
        '", "total_price_cents": ' || o.total_price_cents::text ||
        ', "tax_cents": ' || o.tax_cents::text ||
        ', "shipping_cents": ' || o.shipping_cents::text ||
        ', "action_timestamp": "' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"') ||
        '"}' AS JSONB
    ),
    '127.0.0.1',
    'Mozilla/5.0 (Migration Agent; PostgreSQL 16)'
FROM orders o
JOIN app_users u ON o.user_id = u.id;

INSERT INTO organization_reports (organization_id, report_type, report_data)
WITH product_sales AS (
    SELECT
        p.organization_id,
        p.id AS product_id,
        p.name AS product_name,
        p.sku,
        COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
        COALESCE(SUM(oi.total_price_cents), 0) AS total_revenue_cents,
        COALESCE(AVG(oi.unit_price_cents), 0)::numeric(12,2) AS average_selling_price
    FROM products p
    LEFT JOIN order_items oi ON p.id = oi.product_id
    GROUP BY p.organization_id, p.id, p.name, p.sku
),
organization_aggregates AS (
    SELECT
        organization_id,
        COUNT(DISTINCT product_id) AS total_products,
        SUM(total_units_sold) AS grand_total_units,
        SUM(total_revenue_cents) AS grand_total_revenue,
        MAX(total_revenue_cents) AS top_product_revenue
    FROM product_sales
    GROUP BY organization_id
)
SELECT
    oa.organization_id,
    'FINANCIAL_AND_INVENTORY_SUMMARY',
    CAST(
        '{"total_products_tracked": ' || oa.total_products::text ||
        ', "grand_total_units_sold": ' || oa.grand_total_units::text ||
        ', "grand_total_revenue_dollars": ' || (oa.grand_total_revenue / 100.0)::text ||
        ', "top_product_revenue_dollars": ' || (COALESCE(oa.top_product_revenue, 0) / 100.0)::text ||
        ', "report_meta": {"engine_version": "PG16", "calculated_at": "' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') || '"}}'
        AS JSONB
    )
FROM organization_aggregates oa;

GRANT USAGE ON SCHEMA public TO erp_admin, erp_readonly, erp_app;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_reports TO erp_app;

GRANT SELECT ON TABLE organizations TO erp_readonly;
GRANT SELECT ON TABLE app_users TO erp_readonly;
GRANT SELECT ON TABLE products TO erp_readonly;
GRANT SELECT ON TABLE orders TO erp_readonly;
GRANT SELECT ON TABLE order_items TO erp_readonly;
GRANT SELECT ON TABLE audit_logs TO erp_readonly;
GRANT SELECT ON TABLE organization_reports TO erp_readonly;