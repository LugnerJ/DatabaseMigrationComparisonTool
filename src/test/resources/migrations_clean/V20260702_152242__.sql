DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS user_data_reader;
DROP ROLE IF EXISTS user_data_writer;
DROP ROLE IF EXISTS user_data_admin;
DROP ROLE IF EXISTS role_app_readonly;
DROP ROLE IF EXISTS role_app_write;
DROP ROLE IF EXISTS role_app_admin;

CREATE ROLE role_app_readonly NOLOGIN;
CREATE ROLE role_app_write NOLOGIN;
CREATE ROLE role_app_admin NOLOGIN;

CREATE ROLE user_data_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_data_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_data_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT role_app_readonly TO user_data_reader;
GRANT role_app_write TO user_data_writer;
GRANT role_app_admin TO user_data_admin;
GRANT role_app_readonly TO role_app_write;
GRANT role_app_write TO role_app_admin;

CREATE SCHEMA app_core;

CREATE TABLE app_core.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    external_key VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(120) NOT NULL,
    billing_email VARCHAR(200) NOT NULL,
    support_email VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    risk_tier INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_risk_tier_range CHECK (risk_tier BETWEEN 1 AND 5)
);

CREATE TABLE app_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(200) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    locale VARCHAR(16) NOT NULL DEFAULT 'en_US',
    time_zone VARCHAR(64) NOT NULL DEFAULT 'UTC',
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_unique_org_username UNIQUE (organization_id, username),
    CONSTRAINT app_users_unique_email UNIQUE (email),
    CONSTRAINT app_users_failed_login_nonnegative CHECK (failed_login_count >= 0)
);

CREATE TABLE app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    code VARCHAR(40) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(24) NOT NULL DEFAULT 'planned',
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    priority INTEGER NOT NULL DEFAULT 3,
    started_at DATE,
    ended_at DATE,
    created_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_unique_org_code UNIQUE (organization_id, code),
    CONSTRAINT projects_budget_nonnegative CHECK (budget >= 0),
    CONSTRAINT projects_priority_range CHECK (priority BETWEEN 1 AND 5)
);

CREATE TABLE app_core.project_memberships (
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    role_name VARCHAR(40) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100,
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE,
    left_at DATE,
    is_primary_contact BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT project_memberships_unique_project_user UNIQUE (project_id, user_id),
    CONSTRAINT project_memberships_allocation_range CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE app_core.product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    category_code VARCHAR(40) NOT NULL,
    category_name VARCHAR(140) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_unique_org_code UNIQUE (organization_id, category_code)
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES app_core.product_categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(60) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'EA',
    base_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(5,2) NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unique_org_sku UNIQUE (organization_id, sku),
    CONSTRAINT products_base_price_nonnegative CHECK (base_price >= 0),
    CONSTRAINT products_tax_rate_range CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE app_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    city VARCHAR(120),
    country_code CHAR(2),
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_unique_org_code UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE app_core.inventory_transactions (
    inventory_transaction_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE RESTRICT,
    transaction_type VARCHAR(20) NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_cost NUMERIC(12,4) NOT NULL DEFAULT 0,
    reference_code VARCHAR(100),
    occurred_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    notes TEXT,
    CONSTRAINT inventory_transactions_quantity_not_zero CHECK (quantity <> 0),
    CONSTRAINT inventory_transactions_unit_cost_nonnegative CHECK (unit_cost >= 0)
);

CREATE TABLE app_core.sales_orders (
    sales_order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    order_number VARCHAR(50) NOT NULL,
    customer_name VARCHAR(200) NOT NULL,
    customer_email VARCHAR(200),
    status VARCHAR(24) NOT NULL DEFAULT 'draft',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    ordered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    approved_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    approved_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT sales_orders_unique_org_number UNIQUE (organization_id, order_number),
    CONSTRAINT sales_orders_amounts_nonnegative CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0)
);

CREATE TABLE app_core.sales_order_items (
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES app_core.sales_orders(sales_order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    ordered_quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    line_discount NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT sales_order_items_unique_order_line UNIQUE (sales_order_id, line_number),
    CONSTRAINT sales_order_items_quantity_positive CHECK (ordered_quantity > 0),
    CONSTRAINT sales_order_items_prices_nonnegative CHECK (unit_price >= 0 AND line_discount >= 0 AND line_tax >= 0 AND line_total >= 0)
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES app_core.sales_orders(sales_order_id) ON DELETE CASCADE,
    payment_reference VARCHAR(80) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    paid_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    received_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'received',
    CONSTRAINT payments_unique_reference UNIQUE (payment_reference),
    CONSTRAINT payments_amount_positive CHECK (amount > 0)
);

CREATE TABLE app_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    severity VARCHAR(20) NOT NULL DEFAULT 'info',
    ip_address_text VARCHAR(64),
    user_agent TEXT,
    event_payload TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_core.notification_queue (
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    recipient_address VARCHAR(255) NOT NULL,
    channel VARCHAR(20) NOT NULL,
    template_code VARCHAR(80) NOT NULL,
    payload_text TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    attempt_count INTEGER NOT NULL DEFAULT 0,
    next_attempt_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_queue_attempt_count_nonnegative CHECK (attempt_count >= 0)
);

CREATE TABLE app_core.system_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_core.organizations(organization_id) ON DELETE CASCADE,
    setting_scope VARCHAR(24) NOT NULL,
    setting_key VARCHAR(120) NOT NULL,
    setting_value TEXT NOT NULL,
    description TEXT,
    updated_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT system_settings_unique_scope_key_org UNIQUE (organization_id, setting_scope, setting_key)
);

CREATE INDEX idx_app_users_org_locked ON app_core.app_users (organization_id, is_locked);
CREATE INDEX idx_projects_org_status_priority ON app_core.projects (organization_id, status, priority);
CREATE INDEX idx_project_memberships_project_role ON app_core.project_memberships (project_id, role_name);
CREATE INDEX idx_products_org_category ON app_core.products (organization_id, category_id);
CREATE INDEX idx_inventory_transactions_product_time ON app_core.inventory_transactions (product_id, occurred_at);
CREATE INDEX idx_sales_orders_org_status_time ON app_core.sales_orders (organization_id, status, ordered_at);
CREATE INDEX idx_sales_order_items_order_product ON app_core.sales_order_items (sales_order_id, product_id);
CREATE INDEX idx_payments_order_paid_at ON app_core.payments (sales_order_id, paid_at);
CREATE INDEX idx_audit_events_actor_time ON app_core.audit_events (actor_user_id, created_at);
CREATE INDEX idx_notification_queue_status_next_attempt ON app_core.notification_queue (status, next_attempt_at);

INSERT INTO app_core.organizations (
    external_key,
    legal_name,
    display_name,
    billing_email,
    support_email,
    is_active,
    risk_tier
) VALUES (
    LOWER(REPLACE(TRIM(BOTH FROM 'NORTHWIND-HQ'), '-', '_')),
    CONCAT('Northwind ', 'Global ', 'Holdings ', 'LLC'),
    CONCAT('Northwind', ' ', 'Global'),
    CONCAT('billing+', LOWER(REPLACE('Northwind Global', ' ', '.')), '@example.com'),
    CONCAT('support+', LOWER(REPLACE('Northwind Global', ' ', '.')), '@example.com'),
    TRUE,
    2
);

INSERT INTO app_core.app_users (
    organization_id,
    username,
    email,
    password_hash,
    locale,
    time_zone,
    is_locked,
    failed_login_count
)
SELECT
    o.organization_id,
    LOWER(REPLACE('System Administrator', ' ', '_')),
    CONCAT('sysadmin@', LOWER(REPLACE(o.display_name, ' ', '')), '.example'),
    CONCAT('sha256$', REPEAT('a1', 32)),
    'en_US',
    'UTC',
    FALSE,
    0
FROM app_core.organizations o
WHERE o.external_key = LOWER(REPLACE(TRIM(BOTH FROM 'NORTHWIND-HQ'), '-', '_'));

INSERT INTO app_core.system_settings (
    organization_id,
    setting_scope,
    setting_key,
    setting_value,
    description,
    updated_by_user_id
)
SELECT
    o.organization_id,
    'organization',
    'retention.policy.days',
    CONCAT(
        LPAD(CAST((300 + 60 + 5) AS VARCHAR), 4, '0'),
        ':',
        LOWER(REPLACE('DAYS_ACTIVE', '_', '-')),
        ':',
        TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDDHH24MISS')
    ),
    CONCAT(
        'Retention policy for ',
        o.display_name,
        ' using computed baseline ',
        CAST((12 * 30 + 5) AS VARCHAR),
        ' days'
    ),
    u.user_id
FROM app_core.organizations o
JOIN app_core.app_users u ON u.organization_id = o.organization_id
WHERE u.username = LOWER(REPLACE('System Administrator', ' ', '_'));

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO role_app_readonly;
GRANT USAGE ON SCHEMA app_core TO role_app_write;
GRANT USAGE ON SCHEMA app_core TO role_app_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO role_app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO role_app_write;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO role_app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO role_app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO role_app_write;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO role_app_admin;