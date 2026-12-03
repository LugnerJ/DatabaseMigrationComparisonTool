
DROP ROLE IF EXISTS svc_api;
DROP ROLE IF EXISTS svc_reporting;
DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE migration_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE svc_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readwrite TO svc_api;
GRANT app_readonly TO svc_reporting;

CREATE SCHEMA enterprise_core;

REVOKE ALL ON SCHEMA enterprise_core FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise_core TO app_readwrite;
GRANT USAGE ON SCHEMA enterprise_core TO app_readonly;
GRANT CREATE ON SCHEMA enterprise_core TO migration_owner;

CREATE TABLE enterprise_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(30) NOT NULL UNIQUE,
    legal_name VARCHAR(220) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    service_tier VARCHAR(30) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenants_service_tier_chk CHECK (service_tier IN ('starter', 'growth', 'enterprise'))
);

CREATE TABLE enterprise_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    external_ref VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    full_name VARCHAR(180) NOT NULL,
    user_status VARCHAR(25) NOT NULL DEFAULT 'active',
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_status_chk CHECK (user_status IN ('active', 'invited', 'disabled', 'locked')),
    CONSTRAINT app_users_failed_login_chk CHECK (failed_login_count BETWEEN 0 AND 999),
    CONSTRAINT app_users_tenant_external_ref_uk UNIQUE (tenant_id, external_ref),
    CONSTRAINT app_users_tenant_email_uk UNIQUE (tenant_id, email)
);

CREATE TABLE enterprise_core.departments (
    department_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(180) NOT NULL,
    manager_user_id BIGINT REFERENCES enterprise_core.app_users(user_id) ON DELETE RESTRICT,
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_budget_amount_chk CHECK (budget_amount >= 0),
    CONSTRAINT departments_tenant_department_code_uk UNIQUE (tenant_id, department_code)
);

CREATE TABLE enterprise_core.customer_accounts (
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    account_number VARCHAR(50) NOT NULL,
    company_name VARCHAR(220) NOT NULL,
    account_status VARCHAR(30) NOT NULL DEFAULT 'prospect',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    risk_score INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_accounts_status_chk CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_accounts_credit_limit_chk CHECK (credit_limit >= 0),
    CONSTRAINT customer_accounts_payment_terms_chk CHECK (payment_terms_days BETWEEN 0 AND 180),
    CONSTRAINT customer_accounts_risk_score_chk CHECK (risk_score BETWEEN 0 AND 100),
    CONSTRAINT customer_accounts_tenant_account_number_uk UNIQUE (tenant_id, account_number)
);

CREATE TABLE enterprise_core.customer_contacts (
    contact_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES enterprise_core.customer_accounts(customer_id) ON DELETE CASCADE,
    contact_name VARCHAR(180) NOT NULL,
    contact_email VARCHAR(320) NOT NULL,
    contact_phone VARCHAR(40),
    role_title VARCHAR(120),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contacts_customer_email_uk UNIQUE (customer_id, contact_email)
);

CREATE TABLE enterprise_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    sku VARCHAR(60) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    unit_cost NUMERIC(14,2) NOT NULL,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    reorder_point INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_cost_chk CHECK (unit_cost >= 0),
    CONSTRAINT products_reorder_point_chk CHECK (reorder_point >= 0),
    CONSTRAINT products_tenant_sku_uk UNIQUE (tenant_id, sku)
);

CREATE TABLE enterprise_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    country_code CHAR(2) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_tenant_warehouse_code_uk UNIQUE (tenant_id, warehouse_code)
);

CREATE TABLE enterprise_core.stock_levels (
    stock_level_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES enterprise_core.warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES enterprise_core.products(product_id) ON DELETE RESTRICT,
    on_hand_quantity NUMERIC(14,3) NOT NULL DEFAULT 0,
    reserved_quantity NUMERIC(14,3) NOT NULL DEFAULT 0,
    inbound_quantity NUMERIC(14,3) NOT NULL DEFAULT 0,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT stock_levels_quantities_chk CHECK (
        on_hand_quantity >= 0
        AND reserved_quantity >= 0
        AND inbound_quantity >= 0
        AND reserved_quantity <= on_hand_quantity + inbound_quantity
    ),
    CONSTRAINT stock_levels_unique_warehouse_product_uk UNIQUE (warehouse_id, product_id)
);

CREATE TABLE enterprise_core.sales_orders (
    sales_order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES enterprise_core.customer_accounts(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(50) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_by_user_id BIGINT REFERENCES enterprise_core.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_orders_status_chk CHECK (order_status IN ('draft', 'submitted', 'approved', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_orders_amounts_chk CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT sales_orders_tenant_order_number_uk UNIQUE (tenant_id, order_number)
);

CREATE TABLE enterprise_core.sales_order_items (
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES enterprise_core.sales_orders(sales_order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES enterprise_core.products(product_id) ON DELETE RESTRICT,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_percent NUMERIC(6,3) NOT NULL DEFAULT 0.000,
    line_subtotal NUMERIC(14,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT sales_order_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT sales_order_items_discount_chk CHECK (discount_percent >= 0 AND discount_percent <= 100),
    CONSTRAINT sales_order_items_amounts_chk CHECK (line_subtotal >= 0 AND line_total >= 0)
);

CREATE TABLE enterprise_core.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    sales_order_id BIGINT NOT NULL REFERENCES enterprise_core.sales_orders(sales_order_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    paid_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_chk CHECK (invoice_status IN ('issued', 'partially_paid', 'paid', 'overdue', 'cancelled')),
    CONSTRAINT invoices_amounts_chk CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
        AND paid_amount >= 0
        AND paid_amount <= total_amount
    ),
    CONSTRAINT invoices_tenant_invoice_number_uk UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE enterprise_core.payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES enterprise_core.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(80) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14,2) NOT NULL,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_method_chk CHECK (payment_method IN ('bank_transfer', 'card', 'wallet', 'cash')),
    CONSTRAINT payment_transactions_status_chk CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_chk CHECK (amount > 0),
    CONSTRAINT payment_transactions_reference_uk UNIQUE (payment_reference)
);

CREATE TABLE enterprise_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES enterprise_core.app_users(user_id) ON DELETE RESTRICT,
    entity_name VARCHAR(100) NOT NULL,
    entity_id BIGINT NOT NULL,
    action_name VARCHAR(60) NOT NULL,
    action_result VARCHAR(20) NOT NULL,
    event_message TEXT NOT NULL,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip VARCHAR(64),
    CONSTRAINT audit_events_result_chk CHECK (action_result IN ('success', 'failure', 'warning'))
);

CREATE VIEW enterprise_core.v_sales_order_financials AS
SELECT
    so.sales_order_id,
    so.tenant_id,
    so.order_number,
    so.order_status,
    so.order_date,
    so.currency_code,
    so.subtotal_amount,
    so.discount_amount,
    so.tax_amount,
    so.shipping_amount,
    so.total_amount,
    COALESCE(inv.invoice_count, 0) AS invoice_count,
    COALESCE(inv.total_invoiced_amount, 0.00) AS total_invoiced_amount,
    COALESCE(inv.total_paid_amount, 0.00) AS total_paid_amount
FROM enterprise_core.sales_orders so
LEFT JOIN (
    SELECT
        i.sales_order_id,
        COUNT(*) AS invoice_count,
        SUM(i.total_amount) AS total_invoiced_amount,
        SUM(i.paid_amount) AS total_paid_amount
    FROM enterprise_core.invoices i
    GROUP BY i.sales_order_id
) inv
    ON inv.sales_order_id = so.sales_order_id;

CREATE INDEX idx_app_users_tenant_status ON enterprise_core.app_users (tenant_id, user_status, created_at DESC);
CREATE INDEX idx_departments_tenant_operational ON enterprise_core.departments (tenant_id, is_operational, department_name);
CREATE INDEX idx_customer_accounts_tenant_status ON enterprise_core.customer_accounts (tenant_id, account_status, company_name);
CREATE INDEX idx_products_tenant_category ON enterprise_core.products (tenant_id, category_name, is_discontinued);
CREATE INDEX idx_stock_levels_tenant_warehouse ON enterprise_core.stock_levels (tenant_id, warehouse_id, product_id);
CREATE INDEX idx_sales_orders_tenant_date ON enterprise_core.sales_orders (tenant_id, order_date DESC, order_status);
CREATE INDEX idx_sales_order_items_order ON enterprise_core.sales_order_items (sales_order_id, product_id);
CREATE INDEX idx_invoices_tenant_status_due ON enterprise_core.invoices (tenant_id, invoice_status, due_date);
CREATE INDEX idx_payment_transactions_invoice_status ON enterprise_core.payment_transactions (invoice_id, payment_status, processed_at);
CREATE INDEX idx_audit_events_tenant_time ON enterprise_core.audit_events (tenant_id, event_time DESC, entity_name);

INSERT INTO enterprise_core.tenants (tenant_code, legal_name, billing_email, service_tier, is_active)
VALUES
    ('ACME-US', 'Acme Industrial Systems LLC', 'billing@acme-us.example.com', 'enterprise', TRUE),
    ('BRVO-EU', 'Bravo Distribution GmbH', 'finance@brvo-eu.example.com', 'growth', TRUE),
    ('CRWN-AP', 'Crown Supply Chain Pte Ltd', 'accounts@crwn-ap.example.com', 'starter', TRUE);

INSERT INTO enterprise_core.app_users (tenant_id, external_ref, email, full_name, user_status, failed_login_count, last_login_at)
SELECT
    t.tenant_id,
    'USR-' || t.tenant_code || '-' || LPAD(gs.n::TEXT, 4, '0'),
    LOWER(REPLACE(t.tenant_code, '-', '.')) || '.user' || gs.n::TEXT || '@example.com',
    INITCAP(REPLACE(t.tenant_code, '-', ' ')) || ' User ' || gs.n::TEXT,
    CASE WHEN gs.n % 5 = 0 THEN 'invited' WHEN gs.n % 7 = 0 THEN 'disabled' ELSE 'active' END,
    CASE WHEN gs.n % 9 = 0 THEN 2 WHEN gs.n % 11 = 0 THEN 4 ELSE 0 END,
    CURRENT_TIMESTAMP - (gs.n || ' hours')::INTERVAL
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 8) AS n) gs;

INSERT INTO enterprise_core.departments (tenant_id, department_code, department_name, manager_user_id, budget_amount, is_operational)
SELECT
    t.tenant_id,
    'DEP-' || UPPER(SUBSTRING(t.tenant_code FROM 1 FOR 2)) || '-' || LPAD(s.n::TEXT, 3, '0'),
    CASE WHEN s.n = 1 THEN 'Operations and Logistics' WHEN s.n = 2 THEN 'Sales and Commercial Excellence' ELSE 'Finance and Corporate Planning' END,
    u.user_id,
    (100000.00 + s.n * 17500.25)::NUMERIC(14,2),
    TRUE
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 3) AS n) s
JOIN LATERAL (
    SELECT au.user_id
    FROM enterprise_core.app_users au
    WHERE au.tenant_id = t.tenant_id AND au.user_status = 'active'
    ORDER BY au.user_id
    LIMIT 1 OFFSET s.n - 1
) u ON TRUE;

INSERT INTO enterprise_core.customer_accounts (tenant_id, account_number, company_name, account_status, credit_limit, payment_terms_days, risk_score)
SELECT
    t.tenant_id,
    'CUST-' || t.tenant_code || '-' || LPAD(gs.n::TEXT, 5, '0'),
    INITCAP(REPLACE(t.tenant_code, '-', ' ')) || ' Customer ' || gs.n::TEXT,
    CASE WHEN gs.n % 6 = 0 THEN 'suspended' WHEN gs.n % 4 = 0 THEN 'prospect' ELSE 'active' END,
    (5000 + gs.n * 1250 + CASE WHEN t.service_tier = 'enterprise' THEN 10000 WHEN t.service_tier = 'growth' THEN 5000 ELSE 0 END)::NUMERIC(14,2),
    CASE WHEN gs.n % 3 = 0 THEN 45 WHEN gs.n % 5 = 0 THEN 60 ELSE 30 END,
    LEAST(100, GREATEST(0, gs.n * 9 + LENGTH(t.tenant_code) * 3))
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 12) AS n) gs;

INSERT INTO enterprise_core.customer_contacts (customer_id, contact_name, contact_email, contact_phone, role_title, is_primary)
SELECT
    c.customer_id,
    c.company_name || ' Primary Contact',
    LOWER(REPLACE(c.account_number, '-', '.')) || '@contacts.example.com',
    '+1-555-' || LPAD((c.customer_id % 10000)::TEXT, 4, '0'),
    'Procurement Manager',
    TRUE
FROM enterprise_core.customer_accounts c;

INSERT INTO enterprise_core.products (tenant_id, sku, product_name, category_name, unit_price, unit_cost, is_discontinued, reorder_point)
SELECT
    t.tenant_id,
    'SKU-' || t.tenant_code || '-' || LPAD(gs.n::TEXT, 4, '0'),
    CASE WHEN gs.n % 5 = 0 THEN 'High Capacity Storage Unit ' || gs.n::TEXT WHEN gs.n % 3 = 0 THEN 'Automated Packing Module ' || gs.n::TEXT ELSE 'Industrial Conveyor Segment ' || gs.n::TEXT END,
    CASE WHEN gs.n % 2 = 0 THEN 'hardware' WHEN gs.n % 3 = 0 THEN 'automation' ELSE 'components' END,
    ROUND((50 + gs.n * 13.37 + CASE WHEN t.service_tier = 'enterprise' THEN 22.50 ELSE 11.25 END)::NUMERIC, 2),
    ROUND((30 + gs.n * 8.41 + CASE WHEN t.service_tier = 'enterprise' THEN 16.75 ELSE 9.10 END)::NUMERIC, 2),
    (gs.n % 11 = 0),
    10 + (gs.n % 7) * 5
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 20) AS n) gs;

INSERT INTO enterprise_core.warehouses (tenant_id, warehouse_code, warehouse_name, country_code, city_name, is_active)
SELECT
    t.tenant_id,
    'WH-' || t.tenant_code || '-' || LPAD(gs.n::TEXT, 2, '0'),
    INITCAP(REPLACE(t.tenant_code, '-', ' ')) || ' Regional Warehouse ' || gs.n::TEXT,
    CASE WHEN gs.n % 3 = 0 THEN 'DE' WHEN gs.n % 2 = 0 THEN 'US' ELSE 'SG' END,
    CASE WHEN gs.n % 3 = 0 THEN 'Berlin' WHEN gs.n % 2 = 0 THEN 'Chicago' ELSE 'Singapore' END,
    TRUE
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 3) AS n) gs;

INSERT INTO enterprise_core.stock_levels (tenant_id, warehouse_id, product_id, on_hand_quantity, reserved_quantity, inbound_quantity)
SELECT
    w.tenant_id,
    w.warehouse_id,
    p.product_id,
    ROUND((75 + (p.product_id % 23) * 4 + (w.warehouse_id % 7) * 6)::NUMERIC, 3),
    ROUND((5 + (p.product_id % 5) * 2)::NUMERIC, 3),
    ROUND((10 + (w.warehouse_id % 4) * 3 + (p.product_id % 6))::NUMERIC, 3)
FROM enterprise_core.warehouses w
JOIN enterprise_core.products p ON p.tenant_id = w.tenant_id
WHERE p.product_id % 4 = w.warehouse_id % 4;

INSERT INTO enterprise_core.sales_orders (tenant_id, customer_id, order_number, order_status, order_date, currency_code, notes, created_by_user_id)
SELECT
    c.tenant_id,
    c.customer_id,
    'SO-' || t.tenant_code || '-' || LPAD(rn::TEXT, 6, '0'),
    CASE WHEN rn % 5 = 0 THEN 'draft' WHEN rn % 4 = 0 THEN 'approved' ELSE 'submitted' END,
    CURRENT_DATE - ((rn * 2)::INTEGER),
    CASE WHEN t.tenant_code LIKE '%EU' THEN 'EUR' WHEN t.tenant_code LIKE '%AP' THEN 'SGD' ELSE 'USD' END,
    'Autogenerated order for migration validation and performance baseline dataset',
    (
        SELECT MIN(u.user_id)
        FROM enterprise_core.app_users u
        WHERE u.tenant_id = c.tenant_id AND u.user_status = 'active'
    )
FROM (
    SELECT
        ca.customer_id,
        ca.tenant_id,
        ROW_NUMBER() OVER (PARTITION BY ca.tenant_id ORDER BY ca.customer_id) AS rn
    FROM enterprise_core.customer_accounts ca
    WHERE ca.account_status IN ('active', 'prospect')
) c
JOIN enterprise_core.tenants t ON t.tenant_id = c.tenant_id
WHERE c.rn <= 8;

INSERT INTO enterprise_core.sales_order_items (sales_order_id, product_id, quantity, unit_price, discount_percent, line_subtotal, line_total)
SELECT
    so.sales_order_id,
    p.product_id,
    (1 + (p.product_id % 5))::NUMERIC(14,3),
    p.unit_price,
    CASE WHEN p.product_id % 4 = 0 THEN 5.000 WHEN p.product_id % 7 = 0 THEN 10.000 ELSE 0.000 END,
    ROUND(((1 + (p.product_id % 5))::NUMERIC * p.unit_price), 2),
    ROUND(((1 + (p.product_id % 5))::NUMERIC * p.unit_price) * (1 - (CASE WHEN p.product_id % 4 = 0 THEN 0.05 WHEN p.product_id % 7 = 0 THEN 0.10 ELSE 0.00 END)), 2)
FROM enterprise_core.sales_orders so
JOIN LATERAL (
    SELECT pr.product_id, pr.unit_price
    FROM enterprise_core.products pr
    WHERE pr.tenant_id = so.tenant_id AND pr.is_discontinued = FALSE
    ORDER BY pr.product_id
    LIMIT 3
) p ON TRUE;

UPDATE enterprise_core.sales_orders so
SET
    subtotal_amount = x.sum_subtotal,
    discount_amount = x.sum_subtotal - x.sum_total,
    tax_amount = ROUND(x.sum_total * 0.08, 2),
    shipping_amount = CASE WHEN so.order_status IN ('submitted', 'approved', 'fulfilled') THEN 15.00 ELSE 0.00 END,
    total_amount = ROUND(x.sum_total * 1.08, 2) + CASE WHEN so.order_status IN ('submitted', 'approved', 'fulfilled') THEN 15.00 ELSE 0.00 END
FROM (
    SELECT
        soi.sales_order_id,
        ROUND(SUM(soi.line_subtotal), 2) AS sum_subtotal,
        ROUND(SUM(soi.line_total), 2) AS sum_total
    FROM enterprise_core.sales_order_items soi
    GROUP BY soi.sales_order_id
) x
WHERE x.sales_order_id = so.sales_order_id;

INSERT INTO enterprise_core.invoices (tenant_id, sales_order_id, invoice_number, invoice_status, issue_date, due_date, subtotal_amount, tax_amount, total_amount, paid_amount)
SELECT
    so.tenant_id,
    so.sales_order_id,
    'INV-' || so.order_number,
    CASE WHEN so.order_status = 'approved' THEN 'partially_paid' ELSE 'issued' END,
    so.order_date + 1,
    so.order_date + 31,
    so.subtotal_amount,
    so.tax_amount,
    so.total_amount,
    CASE WHEN so.order_status = 'approved' THEN ROUND(so.total_amount * 0.40, 2) ELSE 0.00 END
FROM enterprise_core.sales_orders so
WHERE so.order_status IN ('submitted', 'approved');

INSERT INTO enterprise_core.payment_transactions (invoice_id, payment_reference, payment_method, payment_status, amount, processed_at)
SELECT
    i.invoice_id,
    'PAY-' || i.invoice_number || '-' || LPAD(i.invoice_id::TEXT, 5, '0'),
    CASE WHEN i.invoice_id % 4 = 0 THEN 'card' WHEN i.invoice_id % 3 = 0 THEN 'wallet' ELSE 'bank_transfer' END,
    CASE WHEN i.paid_amount > 0 THEN 'captured' ELSE 'pending' END,
    CASE WHEN i.paid_amount > 0 THEN i.paid_amount ELSE ROUND(i.total_amount * 0.25, 2) END,
    CASE WHEN i.paid_amount > 0 THEN CURRENT_TIMESTAMP - (i.invoice_id || ' minutes')::INTERVAL ELSE NULL END
FROM enterprise_core.invoices i;

INSERT INTO enterprise_core.audit_events (tenant_id, actor_user_id, entity_name, entity_id, action_name, action_result, event_message, source_ip)
SELECT
    so.tenant_id,
    so.created_by_user_id,
    'sales_orders',
    so.sales_order_id,
    'create',
    CASE WHEN so.order_status = 'cancelled' THEN 'warning' ELSE 'success' END,
    'Sales order created with lifecycle status ' || so.order_status || ' and total amount ' || so.total_amount::TEXT,
    '10.20.' || (so.sales_order_id % 255)::TEXT || '.' || ((so.sales_order_id * 3) % 255)::TEXT
FROM enterprise_core.sales_orders so;

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_core FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_core TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_core TO app_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_core TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_core TO app_readonly;

REVOKE INSERT, UPDATE, DELETE ON enterprise_core.audit_events FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_core.invoices FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON enterprise_core.payment_transactions FROM app_readonly;