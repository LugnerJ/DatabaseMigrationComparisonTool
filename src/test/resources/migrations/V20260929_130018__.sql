DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS order_header;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS app_user;
DROP TABLE IF EXISTS tenant;
DROP TABLE IF EXISTS audit_log;

DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reporter;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_read_role;

CREATE ROLE app_admin_role;
CREATE ROLE app_read_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin_role TO app_user_admin;
GRANT app_read_role TO app_user_reporter;

CREATE TABLE tenant (
    tenant_id UUID PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    tier VARCHAR(50) DEFAULT 'standard' NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_tier CHECK (tier IN ('standard', 'premium', 'enterprise', 'free'))
);

CREATE TABLE app_user (
    user_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    user_status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    failed_login_attempts INT DEFAULT 0 NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_user_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id),
    CONSTRAINT chk_status CHECK (user_status IN ('pending', 'active', 'suspended', 'archived')),
    CONSTRAINT chk_failed_attempts CHECK (failed_login_attempts >= 0)
);

CREATE TABLE product_catalog (
    product_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL,
    inventory_count INT DEFAULT 0 NOT NULL,
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_product_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id),
    CONSTRAINT chk_price CHECK (price >= 0.0000),
    CONSTRAINT chk_discount CHECK (discount_rate >= 0.0000 AND discount_rate <= 1.0000),
    CONSTRAINT chk_inventory CHECK (inventory_count >= 0),
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE order_header (
    order_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    user_id UUID NOT NULL,
    order_number VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'draft' NOT NULL,
    total_tax NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_discount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    billing_address JSONB NOT NULL,
    shipping_address JSONB NOT NULL,
    ordered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id),
    CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES app_user(user_id),
    CONSTRAINT chk_order_status CHECK (order_status IN ('draft', 'placed', 'paid', 'shipped', 'cancelled', 'refunded')),
    CONSTRAINT uq_tenant_order_num UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_item (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    line_total NUMERIC(12, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES order_header(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES product_catalog(product_id),
    CONSTRAINT chk_qty CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_item_discount CHECK (discount_amount >= 0.0000),
    CONSTRAINT chk_item_tax CHECK (tax_amount >= 0.0000)
);

CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    tenant_id UUID,
    user_id UUID,
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id VARCHAR(255),
    old_value JSONB,
    new_value JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT SELECT ON tenant TO app_read_role;
GRANT SELECT ON app_user TO app_read_role;
GRANT SELECT ON product_catalog TO app_read_role;
GRANT SELECT ON order_header TO app_read_role;
GRANT SELECT ON order_item TO app_read_role;
GRANT SELECT ON audit_log TO app_read_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON tenant TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_user TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_catalog TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_header TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO app_admin_role;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

INSERT INTO tenant (tenant_id, company_name, is_active, tier, metadata, created_at, updated_at)
VALUES (
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11'::uuid,
    'Global MegaCorp Inc.',
    TRUE,
    'enterprise',
    CAST('{"industry": "technology", "compliance": ["GDPR", "HIPAA", "SOC2"], "billing_cycle": "annual"}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '1 year',
    CURRENT_TIMESTAMP
);

INSERT INTO tenant (tenant_id, company_name, is_active, tier, metadata, created_at, updated_at)
VALUES (
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12'::uuid,
    'SME Innovators Ltd.',
    TRUE,
    'premium',
    CAST('{"industry": "manufacturing", "compliance": ["ISO27001"], "billing_cycle": "monthly"}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '6 months',
    CURRENT_TIMESTAMP
);

INSERT INTO app_user (user_id, tenant_id, username, email, password_hash, user_status, failed_login_attempts, last_login_at, created_at)
SELECT
    'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01'::uuid,
    t.tenant_id,
    'admin_megacorp',
    'admin@megacorp.com',
    'sha256_hash_value_placeholder_1234567890_hashed_and_salted_signatures',
    'active',
    0,
    CURRENT_TIMESTAMP - INTERVAL '2 hours',
    CURRENT_TIMESTAMP - INTERVAL '300 days'
FROM tenant t WHERE t.company_name = 'Global MegaCorp Inc.';

INSERT INTO app_user (user_id, tenant_id, username, email, password_hash, user_status, failed_login_attempts, last_login_at, created_at)
SELECT
    'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02'::uuid,
    t.tenant_id,
    'reporter_megacorp',
    'reports@megacorp.com',
    'sha256_hash_value_placeholder_0987654321_hashed_and_salted_signatures',
    'active',
    1,
    CURRENT_TIMESTAMP - INTERVAL '1 day',
    CURRENT_TIMESTAMP - INTERVAL '200 days'
FROM tenant t WHERE t.company_name = 'Global MegaCorp Inc.';

INSERT INTO product_catalog (product_id, tenant_id, sku, name, description, price, discount_rate, inventory_count, is_available, attributes, created_at)
SELECT
    'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01'::uuid,
    t.tenant_id,
    'SKU-MEGA-001',
    'Enterprise Cloud Compute Node Core-X',
    'High performance compute unit with 128 vCPUs and 512GB RAM dedicated hardware virtualization',
    ROUND((450.0000 * 12.5) + 125.50, 4),
    0.1500,
    150,
    TRUE,
    CAST('{"cpu": 128, "ram_gb": 512, "storage": "2TB NVMe", "gpu": false}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '120 days'
FROM tenant t WHERE t.company_name = 'Global MegaCorp Inc.';

INSERT INTO product_catalog (product_id, tenant_id, sku, name, description, price, discount_rate, inventory_count, is_available, attributes, created_at)
SELECT
    'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02'::uuid,
    t.tenant_id,
    'SKU-MEGA-002',
    'Enterprise Storage Array Array-Y',
    'Ultra-low latency SAN storage array with 50TB RAW Capacity dual controller redundancy',
    ROUND((1200.0000 * 4.0) - 250.00, 4),
    0.1000,
    45,
    TRUE,
    CAST('{"capacity_tb": 50, "protocol": "FC/iSCSI", "ssd_cache_gb": 1024}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '100 days'
FROM tenant t WHERE t.company_name = 'Global MegaCorp Inc.';

INSERT INTO product_catalog (product_id, tenant_id, sku, name, description, price, discount_rate, inventory_count, is_available, attributes, created_at)
SELECT
    'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a03'::uuid,
    t.tenant_id,
    'SKU-SME-901',
    'SME Basic Office Suite License',
    'Comprehensive local productivity suite license with up to 10 active devices',
    ROUND((29.9900 * 1.05), 4),
    0.0500,
    999,
    TRUE,
    CAST('{"devices": 10, "platforms": ["Windows", "MacOS", "Linux"]}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '45 days'
FROM tenant t WHERE t.company_name = 'SME Innovators Ltd.';

INSERT INTO order_header (order_id, tenant_id, user_id, order_number, order_status, total_tax, total_discount, total_amount, billing_address, shipping_address, ordered_at, created_at)
SELECT
    'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01'::uuid,
    t.tenant_id,
    u.user_id,
    'ORD-2023-10001',
    'paid',
    0.0000,
    0.0000,
    0.0000,
    CAST('{"street": "100 Tech Parkway", "city": "Atlanta", "state": "GA", "zip": "30308", "country": "USA"}' AS JSONB),
    CAST('{"street": "100 Tech Parkway", "city": "Atlanta", "state": "GA", "zip": "30308", "country": "USA"}' AS JSONB),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM tenant t
JOIN app_user u ON t.tenant_id = u.tenant_id
WHERE t.company_name = 'Global MegaCorp Inc.' AND u.username = 'admin_megacorp';

INSERT INTO order_item (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, tax_amount, line_total, created_at)
SELECT
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01'::uuid,
    o.order_id,
    p.product_id,
    3,
    p.price,
    ROUND((p.price * p.discount_rate) * 3, 4),
    ROUND((p.price * 0.0825) * 3, 4),
    ROUND(((p.price * (1.0000 - p.discount_rate)) * 3) + ((p.price * 0.0825) * 3), 4),
    CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM order_header o
JOIN product_catalog p ON o.tenant_id = p.tenant_id
WHERE o.order_number = 'ORD-2023-10001' AND p.sku = 'SKU-MEGA-001';

INSERT INTO order_item (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, tax_amount, line_total, created_at)
SELECT
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02'::uuid,
    o.order_id,
    p.product_id,
    1,
    p.price,
    ROUND((p.price * p.discount_rate) * 1, 4),
    ROUND((p.price * 0.0825) * 1, 4),
    ROUND(((p.price * (1.0000 - p.discount_rate)) * 1) + ((p.price * 0.0825) * 1), 4),
    CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM order_header o
JOIN product_catalog p ON o.tenant_id = p.tenant_id
WHERE o.order_number = 'ORD-2023-10001' AND p.sku = 'SKU-MEGA-002';

UPDATE order_header oh
SET
    total_discount = (
        SELECT COALESCE(SUM(oi.discount_amount), 0.0000)
        FROM order_item oi
        WHERE oi.order_id = oh.order_id
    ),
    total_tax = (
        SELECT COALESCE(SUM(oi.tax_amount), 0.0000)
        FROM order_item oi
        WHERE oi.order_id = oh.order_id
    ),
    total_amount = (
        SELECT COALESCE(SUM(oi.line_total), 0.0000)
        FROM order_item oi
        WHERE oi.order_id = oh.order_id
    )
WHERE oh.order_number = 'ORD-2023-10001';

ALTER TABLE tenant ADD COLUMN description TEXT;
ALTER TABLE app_user ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE product_catalog ADD COLUMN supplier_info JSONB DEFAULT '{}'::jsonb NOT NULL;

UPDATE tenant
SET description = 'Enterprise Level Entity - Name: ' || company_name || ' with tier: ' || UPPER(tier) || ' managed under license key ID ' || tenant_id::varchar
WHERE tier = 'enterprise';

UPDATE tenant
SET description = 'Standard/Premium Level SME Entity - Name: ' || company_name || ' with tier: ' || UPPER(tier) || ' managed under license key ID ' || tenant_id::varchar
WHERE tier != 'enterprise';

INSERT INTO audit_log (tenant_id, user_id, action_type, target_table, target_id, old_value, new_value, ip_address, user_agent)
SELECT
    t.tenant_id,
    u.user_id,
    'MIGRATION_INITIALIZATION',
    'tenant',
    t.tenant_id::varchar,
    CAST('{}' AS JSONB),
    CAST(('{"company_name": "' || t.company_name || '", "tier": "' || t.tier || '", "processed_by": "system_migration"}') AS JSONB),
    '127.0.0.1',
    'PostgreSQL Migration Engine V16'
FROM tenant t
LEFT JOIN app_user u ON t.tenant_id = u.tenant_id;