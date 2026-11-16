DROP SCHEMA IF EXISTS corp_platform CASCADE;
CREATE SCHEMA corp_platform;

DROP ROLE IF EXISTS corp_admin;
DROP ROLE IF EXISTS corp_writer;
DROP ROLE IF EXISTS corp_reader;

CREATE ROLE corp_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE ROLE corp_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE ROLE corp_reader
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE TABLE corp_platform.country (
    country_id BIGSERIAL PRIMARY KEY,
    iso_code CHAR(2) NOT NULL UNIQUE,
    iso3_code CHAR(3) NOT NULL UNIQUE,
    country_name VARCHAR(120) NOT NULL UNIQUE,
    region_name VARCHAR(120) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.address (
    address_id BIGSERIAL PRIMARY KEY,
    country_id BIGINT NOT NULL REFERENCES corp_platform.country(country_id) ON DELETE RESTRICT,
    line_1 VARCHAR(200) NOT NULL,
    line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_province VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    latitude NUMERIC(10,7),
    longitude NUMERIC(10,7),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.organization (
    organization_id BIGSERIAL PRIMARY KEY,
    legal_name VARCHAR(220) NOT NULL UNIQUE,
    registration_number VARCHAR(80) NOT NULL UNIQUE,
    tax_identifier VARCHAR(80) NOT NULL UNIQUE,
    billing_address_id BIGINT REFERENCES corp_platform.address(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES corp_platform.address(address_id) ON DELETE RESTRICT,
    organization_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.department (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    cost_center_code VARCHAR(60) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, department_code),
    UNIQUE (organization_id, department_name)
);

CREATE TABLE corp_platform.application_user (
    application_user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    login_name VARCHAR(120) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    user_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.employee_profile (
    employee_profile_id BIGSERIAL PRIMARY KEY,
    application_user_id BIGINT NOT NULL UNIQUE REFERENCES corp_platform.application_user(application_user_id) ON DELETE CASCADE,
    department_id BIGINT NOT NULL REFERENCES corp_platform.department(department_id) ON DELETE RESTRICT,
    manager_profile_id BIGINT REFERENCES corp_platform.employee_profile(employee_profile_id) ON DELETE RESTRICT,
    employee_number VARCHAR(60) NOT NULL UNIQUE,
    employment_type VARCHAR(40) NOT NULL,
    hire_date DATE NOT NULL,
    base_salary NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.customer_account (
    customer_account_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    account_number VARCHAR(80) NOT NULL UNIQUE,
    account_name VARCHAR(220) NOT NULL,
    primary_contact_user_id BIGINT REFERENCES corp_platform.application_user(application_user_id) ON DELETE RESTRICT,
    billing_address_id BIGINT REFERENCES corp_platform.address(address_id) ON DELETE RESTRICT,
    credit_limit NUMERIC(16,2) NOT NULL DEFAULT 0,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    account_status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.project (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    customer_account_id BIGINT REFERENCES corp_platform.customer_account(customer_account_id) ON DELETE RESTRICT,
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_code)
);

CREATE TABLE corp_platform.project_member (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES corp_platform.project(project_id) ON DELETE CASCADE,
    employee_profile_id BIGINT NOT NULL REFERENCES corp_platform.employee_profile(employee_profile_id) ON DELETE CASCADE,
    role_name VARCHAR(120) NOT NULL,
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, employee_profile_id)
);

CREATE TABLE corp_platform.product_catalog (
    product_catalog_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    sku_code VARCHAR(80) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    unit_of_measure VARCHAR(20) NOT NULL,
    list_price NUMERIC(16,2) NOT NULL,
    product_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku_code)
);

CREATE TABLE corp_platform.warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(50) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    address_id BIGINT REFERENCES corp_platform.address(address_id) ON DELETE RESTRICT,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE corp_platform.inventory_transaction (
    inventory_transaction_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES corp_platform.warehouse(warehouse_id) ON DELETE RESTRICT,
    product_catalog_id BIGINT NOT NULL REFERENCES corp_platform.product_catalog(product_catalog_id) ON DELETE RESTRICT,
    transaction_type VARCHAR(30) NOT NULL,
    quantity_delta NUMERIC(16,4) NOT NULL,
    unit_cost NUMERIC(16,4) NOT NULL,
    reference_document VARCHAR(120),
    transaction_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by_user_id BIGINT REFERENCES corp_platform.application_user(application_user_id) ON DELETE RESTRICT
);

CREATE TABLE corp_platform.sales_order (
    sales_order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    customer_account_id BIGINT NOT NULL REFERENCES corp_platform.customer_account(customer_account_id) ON DELETE RESTRICT,
    ordered_by_user_id BIGINT REFERENCES corp_platform.application_user(application_user_id) ON DELETE RESTRICT,
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_date DATE NOT NULL,
    requested_ship_date DATE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corp_platform.sales_order_line (
    sales_order_line_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES corp_platform.sales_order(sales_order_id) ON DELETE CASCADE,
    product_catalog_id BIGINT NOT NULL REFERENCES corp_platform.product_catalog(product_catalog_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity_ordered NUMERIC(16,4) NOT NULL,
    unit_price NUMERIC(16,4) NOT NULL,
    line_discount_amount NUMERIC(16,4) NOT NULL DEFAULT 0,
    line_tax_amount NUMERIC(16,4) NOT NULL DEFAULT 0,
    line_total_amount NUMERIC(16,4) NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (sales_order_id, line_number)
);

CREATE TABLE corp_platform.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES corp_platform.organization(organization_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES corp_platform.application_user(application_user_id) ON DELETE RESTRICT,
    event_category VARCHAR(80) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    object_type VARCHAR(120) NOT NULL,
    object_identifier VARCHAR(200) NOT NULL,
    previous_value TEXT,
    current_value TEXT,
    event_message TEXT NOT NULL,
    source_ip VARCHAR(64),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_address_country_id
ON corp_platform.address (country_id);

CREATE INDEX idx_department_org_id
ON corp_platform.department (organization_id);

CREATE INDEX idx_app_user_org_id
ON corp_platform.application_user (organization_id);

CREATE INDEX idx_employee_department_id
ON corp_platform.employee_profile (department_id);

CREATE INDEX idx_customer_org_id
ON corp_platform.customer_account (organization_id);

CREATE INDEX idx_project_org_id
ON corp_platform.project (organization_id);

CREATE INDEX idx_project_member_project_id
ON corp_platform.project_member (project_id);

CREATE INDEX idx_product_org_id
ON corp_platform.product_catalog (organization_id);

CREATE INDEX idx_warehouse_org_id
ON corp_platform.warehouse (organization_id);

CREATE INDEX idx_inventory_tx_lookup
ON corp_platform.inventory_transaction (organization_id, warehouse_id, product_catalog_id, transaction_at);

CREATE INDEX idx_sales_order_org_customer
ON corp_platform.sales_order (organization_id, customer_account_id, order_date);

CREATE INDEX idx_sales_order_line_order_id
ON corp_platform.sales_order_line (sales_order_id);

CREATE INDEX idx_audit_event_created_at
ON corp_platform.audit_event (created_at);

INSERT INTO corp_platform.country (iso_code, iso3_code, country_name, region_name)
VALUES
('US', 'USA', 'United States', 'North America'),
('DE', 'DEU', 'Germany', 'Europe'),
('JP', 'JPN', 'Japan', 'Asia Pacific');

INSERT INTO corp_platform.address (country_id, line_1, line_2, city, state_province, postal_code, latitude, longitude)
VALUES
(1, '100 Market Street', 'Suite 800', 'San Francisco', 'California', '94105', 37.7892000, -122.3942000),
(2, 'Friedrichstrasse 68', NULL, 'Berlin', 'Berlin', '10117', 52.5200080, 13.4049540),
(3, '2-11-3 Meguro', 'Floor 12', 'Tokyo', 'Tokyo', '153-0063', 35.6762000, 139.6503000);

INSERT INTO corp_platform.organization (legal_name, registration_number, tax_identifier, billing_address_id, shipping_address_id, organization_status)
VALUES
('Northwind Advanced Systems GmbH', 'REG-DE-998877', 'TAX-DE-772211', 2, 2, 'ACTIVE'),
('Pacific Meridian Holdings Inc.', 'REG-US-554433', 'TAX-US-112233', 1, 1, 'ACTIVE');

INSERT INTO corp_platform.department (organization_id, department_code, department_name, cost_center_code)
VALUES
(1, 'FIN', 'Finance', 'CC-1000'),
(1, 'ENG', 'Engineering', 'CC-2000'),
(1, 'OPS', 'Operations', 'CC-3000'),
(2, 'SAL', 'Sales', 'CC-1100'),
(2, 'SUP', 'Support', 'CC-1200');

INSERT INTO corp_platform.application_user (organization_id, login_name, email_address, password_hash, first_name, last_name, phone_number, user_status, failed_login_attempts)
VALUES
(1, 'anna.meyer', 'anna.meyer@example.org', 'iAmAHighlySecure!Password!1', 'Anna', 'Meyer', '+49-30-1000-2000', 'ACTIVE', 0),
(1, 'lukas.schmidt', 'lukas.schmidt@example.org', 'iAmAHighlySecure!Password!1', 'Lukas', 'Schmidt', '+49-30-1000-3000', 'ACTIVE', 0),
(2, 'diana.cole', 'diana.cole@example.com', 'iAmAHighlySecure!Password!1', 'Diana', 'Cole', '+1-415-555-1000', 'ACTIVE', 1);

INSERT INTO corp_platform.employee_profile (application_user_id, department_id, manager_profile_id, employee_number, employment_type, hire_date, base_salary, currency_code)
VALUES
(1, 2, NULL, 'EMP-DE-0001', 'FULL_TIME', DATE '2021-03-01', 92000.00, 'EUR'),
(2, 3, 1, 'EMP-DE-0002', 'FULL_TIME', DATE '2022-07-15', 68000.00, 'EUR'),
(3, 4, NULL, 'EMP-US-0001', 'FULL_TIME', DATE '2020-11-09', 104000.00, 'USD');

INSERT INTO corp_platform.customer_account (organization_id, account_number, account_name, primary_contact_user_id, billing_address_id, credit_limit, payment_terms_days, account_status)
VALUES
(1, 'CUST-10001', 'Urban Mobility Group', 1, 2, 250000.00, 45, 'OPEN'),
(2, 'CUST-20001', 'Blue Horizon Retail', 3, 1, 500000.00, 30, 'OPEN');

INSERT INTO corp_platform.project (organization_id, customer_account_id, project_code, project_name, start_date, end_date, budget_amount, project_status)
VALUES
(1, 1, 'PRJ-ALPHA-01', 'Alpha Platform Consolidation', DATE '2026-01-10', DATE '2026-12-20', 1800000.00, 'ACTIVE'),
(2, 2, 'PRJ-ORBIT-07', 'Orbit Commerce Expansion', DATE '2026-02-01', DATE '2027-01-31', 2400000.00, 'ACTIVE');

INSERT INTO corp_platform.project_member (project_id, employee_profile_id, role_name, allocation_percentage, assignment_start_date, assignment_end_date)
VALUES
(1, 1, 'Program Director', 60.00, DATE '2026-01-10', DATE '2026-12-20'),
(1, 2, 'Operations Lead', 80.00, DATE '2026-01-15', DATE '2026-10-30'),
(2, 3, 'Sales Strategist', 75.00, DATE '2026-02-01', DATE '2027-01-31');

INSERT INTO corp_platform.product_catalog (organization_id, sku_code, product_name, product_description, unit_of_measure, list_price, product_status)
VALUES
(1, 'SKU-DE-ROUTER-AX9', 'Enterprise Router AX9', 'High-throughput edge router for distributed enterprise deployments with multilayer traffic shaping.', 'EA', 1850.00, 'ACTIVE'),
(1, 'SKU-DE-SWITCH-48P', 'Managed Switch 48P', 'Layer-3 managed switch with secure segmentation, advanced QoS, and resilient firmware failover.', 'EA', 1220.00, 'ACTIVE'),
(2, 'SKU-US-ANALYTICS-CLD', 'Cloud Analytics Suite', 'Subscription package for forecasting, churn analytics, and near real-time event stream diagnostics.', 'LICENSE', 399.00, 'ACTIVE');

INSERT INTO corp_platform.warehouse (organization_id, warehouse_code, warehouse_name, address_id, is_primary)
VALUES
(1, 'WH-DE-BER-01', 'Berlin Central Fulfillment', 2, TRUE),
(2, 'WH-US-SFO-01', 'San Francisco Distribution Hub', 1, TRUE);

INSERT INTO corp_platform.inventory_transaction (organization_id, warehouse_id, product_catalog_id, transaction_type, quantity_delta, unit_cost, reference_document, created_by_user_id)
VALUES
(1, 1, 1, 'RECEIPT', 150.0000, 1240.5000, 'PO-DE-2026-00114', 1),
(1, 1, 2, 'RECEIPT', 320.0000, 790.2500, 'PO-DE-2026-00115', 2),
(2, 2, 3, 'RECEIPT', 5000.0000, 210.0000, 'PO-US-2026-00342', 3);

INSERT INTO corp_platform.sales_order (organization_id, customer_account_id, ordered_by_user_id, order_number, order_date, requested_ship_date, order_status, subtotal_amount, discount_amount, tax_amount, total_amount, notes)
VALUES
(1, 1, 1, 'SO-DE-2026-00001', DATE '2026-03-04', DATE '2026-03-18', 'APPROVED', 109500.00, 2500.00, 20230.00, 127230.00, 'Priority fulfillment requested for multi-site rollout.'),
(2, 2, 3, 'SO-US-2026-00001', DATE '2026-03-08', DATE '2026-03-12', 'APPROVED', 79800.00, 0.00, 7581.00, 87381.00, 'License provisioning to commence immediately after payment confirmation.');

INSERT INTO corp_platform.sales_order_line (sales_order_id, product_catalog_id, line_number, quantity_ordered, unit_price, line_discount_amount, line_tax_amount, line_total_amount)
VALUES
(1, 1, 1, 45.0000, 1850.0000, 1500.0000, 7900.0000, 89650.0000),
(1, 2, 2, 20.0000, 1220.0000, 1000.0000, 2330.0000, 25730.0000),
(2, 3, 1, 200.0000, 399.0000, 0.0000, 7581.0000, 87381.0000);

INSERT INTO corp_platform.audit_event (organization_id, actor_user_id, event_category, event_action, object_type, object_identifier, previous_value, current_value, event_message, source_ip)
VALUES
(
    1,
    1,
    'SYSTEM_BOOTSTRAP',
    'INITIAL_DATA_LOAD',
    'SCHEMA',
    'corp_platform',
    NULL,
    'core structures, indexes, and grants created',
    'Bootstrap completed at ' || to_char(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') || ' with initialization context ' || 'countries+addresses+organizations+departments+users+projects+inventory+orders' || ' and validation level ' || 'STRICT',
    '127.0.0.1'
),
(
    2,
    3,
    'SECURITY',
    'ROLE_AND_PERMISSION_CONFIGURATION',
    'ROLE_SET',
    'corp_admin,corp_writer,corp_reader',
    NULL,
    'privileges assigned on schema tables and sequences',
    'Permission sync executed at ' || to_char(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') || ' applying layered grants for operational write access and read-only analytical access under controlled inheritance strategy',
    '127.0.0.1'
);

REVOKE ALL ON SCHEMA corp_platform FROM PUBLIC;
GRANT USAGE ON SCHEMA corp_platform TO corp_admin;
GRANT USAGE ON SCHEMA corp_platform TO corp_writer;
GRANT USAGE ON SCHEMA corp_platform TO corp_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp_platform TO corp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.address TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.organization TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.department TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.application_user TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.employee_profile TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.customer_account TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.project TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.project_member TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.product_catalog TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.warehouse TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.inventory_transaction TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.sales_order TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE corp_platform.sales_order_line TO corp_writer;
GRANT SELECT ON TABLE corp_platform.country TO corp_writer;
GRANT SELECT ON TABLE corp_platform.audit_event TO corp_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA corp_platform TO corp_reader;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA corp_platform TO corp_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA corp_platform TO corp_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp_platform TO corp_reader;