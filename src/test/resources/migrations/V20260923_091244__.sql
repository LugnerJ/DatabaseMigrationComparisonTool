DROP VIEW IF EXISTS v_order_summaries;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS order_header;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS user_profile;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tenant;

DROP USER IF EXISTS migration_reader;
DROP USER IF EXISTS migration_writer;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE user_profile (
    id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    preferences JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_user_profile_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(id) ON DELETE CASCADE,
    CONSTRAINT uq_user_profile_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE product_category (
    id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_product_category_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(id) ON DELETE CASCADE
);

CREATE TABLE product (
    id UUID PRIMARY KEY,
    category_id UUID NOT NULL,
    name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    price NUMERIC(12, 4) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES product_category(id) ON DELETE CASCADE,
    CONSTRAINT uq_product_sku UNIQUE (sku)
);

CREATE TABLE order_header (
    id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    user_id UUID NOT NULL,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_address JSONB NOT NULL,
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_header_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(id) ON DELETE CASCADE,
    CONSTRAINT fk_order_header_user FOREIGN KEY (user_id) REFERENCES user_profile(id) ON DELETE CASCADE
);

CREATE TABLE order_item (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    CONSTRAINT fk_order_item_header FOREIGN KEY (order_id) REFERENCES order_header(id) ON DELETE CASCADE,
    CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
);

CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    tenant_id UUID,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id VARCHAR(100) NOT NULL,
    old_value JSONB,
    new_value JSONB,
    performed_by VARCHAR(255) DEFAULT 'SYSTEM' NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_audit_log_tenant FOREIGN KEY (tenant_id) REFERENCES tenant(id) ON DELETE CASCADE
);

CREATE VIEW v_order_summaries AS
SELECT
    oh.id AS order_id,
    oh.order_number,
    oh.status,
    t.name AS tenant_name,
    up.email AS user_email,
    oh.total_amount,
    COALESCE((
        SELECT SUM(oi.quantity) 
        FROM order_item oi 
        WHERE oi.order_id = oh.id
    ), 0) AS total_items_quantity,
    oh.ordered_at
FROM order_header oh
JOIN tenant t ON oh.tenant_id = t.id
JOIN user_profile up ON oh.user_id = up.id;

WITH inserted_tenant AS (
    INSERT INTO tenant (id, name, subdomain)
    VALUES ('4a9b6c1e-2d8f-43b6-9f1a-5e7c8d9e0f1a', 'Global Enterprise Corp', 'globalcorp')
    RETURNING id
),
inserted_user AS (
    INSERT INTO user_profile (id, tenant_id, email, first_name, last_name, preferences)
    SELECT 'b7c3d2e1-5f6a-4c8d-9e0b-1a2b3c4d5e6f', id, 'admin@globalcorp.com', 'Jane', 'Doe', '{"theme": "dark", "notifications": true}'::jsonb
    FROM inserted_tenant
    RETURNING id, tenant_id
),
inserted_category AS (
    INSERT INTO product_category (id, tenant_id, name, description)
    SELECT 'f5e4d3c2-1b0a-9f8e-7d6c-5b4a3f2e1d0c', tenant_id, 'Electronics', 'High-end electronic devices and accessories'
    FROM inserted_user
    RETURNING id
)
INSERT INTO product (id, category_id, name, sku, price, stock_quantity, attributes)
SELECT 'c1b2a3f4-e5d6-4c7b-8a9e-0f1a2b3c4d5e', id, 'Enterprise Laptop v4', 'EL-V4-990', 1299.9900, 150, '{"cpu": "Intel i9", "ram": "32GB", "storage": "1TB SSD"}'::jsonb
FROM inserted_category;

WITH sample_order AS (
    INSERT INTO order_header (id, tenant_id, user_id, order_number, status, total_amount, tax_amount, shipping_address)
    VALUES (
        'd9c8b7a6-5e4d-3c2b-1a0f-9e8d7c6b5a4f',
        '4a9b6c1e-2d8f-43b6-9f1a-5e7c8d9e0f1a',
        'b7c3d2e1-5f6a-4c8d-9e0b-1a2b3c4d5e6f',
        'ORD-2023-0001',
        'COMPLETED',
        1399.9900,
        100.0000,
        '{"street": "123 Technology Drive", "city": "San Jose", "state": "CA", "zip": "95110"}'::jsonb
    )
    RETURNING id
)
INSERT INTO order_item (id, order_id, product_id, quantity, unit_price, discount_amount)
SELECT 
    'e0d1c2b3-a4f5-9e8d-7c6b-5a4f3e2d1c0b',
    id,
    'c1b2a3f4-e5d6-4c7b-8a9e-0f1a2b3c4d5e',
    1,
    1299.9900,
    0.0000
FROM sample_order;

INSERT INTO audit_log (tenant_id, action, table_name, record_id, new_value)
VALUES (
    '4a9b6c1e-2d8f-43b6-9f1a-5e7c8d9e0f1a',
    'INSERT',
    'order_header',
    'd9c8b7a6-5e4d-3c2b-1a0f-9e8d7c6b5a4f',
    '{"order_number": "ORD-2023-0001", "status": "COMPLETED"}'::jsonb
);

REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE order_header FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE product_category FROM PUBLIC;
REVOKE ALL ON TABLE user_profile FROM PUBLIC;
REVOKE ALL ON TABLE tenant FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;
REVOKE ALL ON v_order_summaries FROM PUBLIC;

GRANT SELECT ON TABLE tenant TO migration_reader;
GRANT SELECT ON TABLE user_profile TO migration_reader;
GRANT SELECT ON TABLE product_category TO migration_reader;
GRANT SELECT ON TABLE product TO migration_reader;
GRANT SELECT ON TABLE order_header TO migration_reader;
GRANT SELECT ON TABLE order_item TO migration_reader;
GRANT SELECT ON TABLE audit_log TO migration_reader;
GRANT SELECT ON v_order_summaries TO migration_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tenant TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profile TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_category TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_header TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_item TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_log TO migration_writer;

GRANT ALL PRIVILEGES ON TABLE tenant TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE user_profile TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE product_category TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE product TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_header TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_item TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO migration_admin;