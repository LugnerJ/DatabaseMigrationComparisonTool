ALTER TABLE IF EXISTS db_departments DROP CONSTRAINT IF EXISTS fk_dept_manager;

DROP TABLE IF EXISTS db_audit_logs;
DROP TABLE IF EXISTS db_transactions;
DROP TABLE IF EXISTS db_order_items;
DROP TABLE IF EXISTS db_orders;
DROP TABLE IF EXISTS db_inventory;
DROP TABLE IF EXISTS db_customers;
DROP TABLE IF EXISTS db_employees;
DROP TABLE IF EXISTS db_departments;
DROP TABLE IF EXISTS db_organizations;
DROP TABLE IF EXISTS db_products;
DROP TABLE IF EXISTS db_users;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_reporter;

CREATE TABLE db_users (
    user_id bigint PRIMARY KEY,
    username varchar(150) NOT NULL UNIQUE,
    email_address varchar(255) NOT NULL UNIQUE,
    password_hash varchar(255) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    failed_login_attempts integer DEFAULT 0 NOT NULL,
    last_login_at timestamp with time zone,
    password_changed_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE db_organizations (
    org_id bigint PRIMARY KEY,
    legal_name varchar(255) NOT NULL,
    trade_name varchar(255),
    tax_identifier varchar(50) NOT NULL UNIQUE,
    registration_number varchar(100),
    headquarters_address text,
    billing_email varchar(255) NOT NULL,
    is_tax_exempt boolean DEFAULT false NOT NULL,
    annual_revenue_currency varchar(3) DEFAULT 'USD' NOT NULL,
    established_on date,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE db_departments (
    dept_id bigint PRIMARY KEY,
    org_id bigint NOT NULL,
    department_name varchar(150) NOT NULL,
    cost_center_code varchar(50) NOT NULL,
    manager_id bigint,
    budget_allocated numeric(15, 4) DEFAULT 0.0000 NOT NULL,
    is_operational boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (org_id) REFERENCES db_organizations(org_id)
);

CREATE TABLE db_employees (
    emp_id bigint PRIMARY KEY,
    user_id bigint UNIQUE,
    dept_id bigint NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    employee_role varchar(100) NOT NULL,
    salary_amount numeric(12, 2) NOT NULL,
    hire_date date NOT NULL,
    termination_date date,
    emergency_contact_json json,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (user_id) REFERENCES db_users(user_id),
    FOREIGN KEY (dept_id) REFERENCES db_departments(dept_id)
);

ALTER TABLE db_departments ADD CONSTRAINT fk_dept_manager FOREIGN KEY (manager_id) REFERENCES db_employees(emp_id);

CREATE TABLE db_customers (
    customer_id bigint PRIMARY KEY,
    org_id bigint,
    contact_first_name varchar(100) NOT NULL,
    contact_last_name varchar(100) NOT NULL,
    company_name varchar(255),
    customer_email varchar(255) NOT NULL UNIQUE,
    customer_phone varchar(50),
    credit_limit numeric(12, 2) DEFAULT 1000.00 NOT NULL,
    is_preferred_partner boolean DEFAULT false NOT NULL,
    shipping_address_street varchar(255),
    shipping_address_city varchar(100),
    shipping_address_state varchar(100),
    shipping_address_postal_code varchar(20),
    shipping_address_country varchar(100),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (org_id) REFERENCES db_organizations(org_id)
);

CREATE TABLE db_products (
    product_id bigint PRIMARY KEY,
    sku varchar(100) NOT NULL UNIQUE,
    product_name varchar(255) NOT NULL,
    product_description text,
    unit_price numeric(12, 4) NOT NULL,
    wholesale_cost numeric(12, 4) NOT NULL,
    weight_kg numeric(8, 3),
    dimensions_lwh varchar(50),
    is_discontinued boolean DEFAULT false NOT NULL,
    minimum_stock_level integer DEFAULT 0 NOT NULL,
    tax_category varchar(50) DEFAULT 'STANDARD' NOT NULL,
    metadata_json json,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE db_inventory (
    inventory_id bigint PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE,
    warehouse_location varchar(100) NOT NULL,
    quantity_on_hand integer DEFAULT 0 NOT NULL,
    quantity_reserved integer DEFAULT 0 NOT NULL,
    quantity_on_order integer DEFAULT 0 NOT NULL,
    last_stock_take_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (product_id) REFERENCES db_products(product_id)
);

CREATE TABLE db_orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    sales_rep_id bigint,
    order_date timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    order_status varchar(50) DEFAULT 'DRAFT' NOT NULL,
    total_amount numeric(15, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount numeric(15, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount numeric(15, 4) DEFAULT 0.0000 NOT NULL,
    shipping_method varchar(100),
    shipping_cost numeric(12, 2) DEFAULT 0.00 NOT NULL,
    estimated_delivery_date date,
    actual_delivery_date date,
    payment_status varchar(50) DEFAULT 'UNPAID' NOT NULL,
    billing_address_street varchar(255),
    billing_address_city varchar(100),
    billing_address_state varchar(100),
    billing_address_postal_code varchar(20),
    billing_address_country varchar(100),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES db_customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES db_employees(emp_id)
);

CREATE TABLE db_order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity_ordered integer NOT NULL,
    unit_price_charged numeric(12, 4) NOT NULL,
    discount_applied numeric(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate_applied numeric(5, 4) DEFAULT 0.0000 NOT NULL,
    item_total_amount numeric(15, 4) NOT NULL,
    fulfillment_status varchar(50) DEFAULT 'PENDING' NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES db_orders(order_id),
    FOREIGN KEY (product_id) REFERENCES db_products(product_id)
);

CREATE TABLE db_transactions (
    transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    payment_gateway_reference varchar(255),
    transaction_type varchar(50) NOT NULL,
    transaction_status varchar(50) NOT NULL,
    amount numeric(15, 4) NOT NULL,
    currency_code varchar(3) DEFAULT 'USD' NOT NULL,
    error_message text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES db_orders(order_id)
);

CREATE TABLE db_audit_logs (
    audit_log_id bigint PRIMARY KEY,
    acting_user_id bigint,
    action_performed varchar(100) NOT NULL,
    target_table varchar(100) NOT NULL,
    target_row_id bigint,
    old_values_json json,
    new_values_json json,
    ip_address_override varchar(45),
    user_agent text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (acting_user_id) REFERENCES db_users(user_id)
);

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE db_users TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_organizations TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_departments TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_employees TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_customers TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_products TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_inventory TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_orders TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_order_items TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_transactions TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE db_audit_logs TO erp_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE db_users TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_organizations TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_departments TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_employees TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_customers TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_products TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_inventory TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_orders TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_order_items TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE db_transactions TO erp_analyst;
GRANT SELECT, INSERT ON TABLE db_audit_logs TO erp_analyst;

GRANT SELECT ON TABLE db_users TO erp_reporter;
GRANT SELECT ON TABLE db_organizations TO erp_reporter;
GRANT SELECT ON TABLE db_departments TO erp_reporter;
GRANT SELECT ON TABLE db_employees TO erp_reporter;
GRANT SELECT ON TABLE db_customers TO erp_reporter;
GRANT SELECT ON TABLE db_products TO erp_reporter;
GRANT SELECT ON TABLE db_inventory TO erp_reporter;
GRANT SELECT ON TABLE db_orders TO erp_reporter;
GRANT SELECT ON TABLE db_order_items TO erp_reporter;
GRANT SELECT ON TABLE db_transactions TO erp_reporter;
GRANT SELECT ON TABLE db_audit_logs TO erp_reporter;

INSERT INTO db_users (user_id, username, email_address, password_hash, is_active, failed_login_attempts, last_login_at, created_at, updated_at)
VALUES
(1, 'system_root', 'root@enterprise-platform.internal', md5('root_system_access_key_2026_salt_xyz'), true, 0, CURRENT_TIMESTAMP - interval '2 hours', CURRENT_TIMESTAMP - interval '30 days', CURRENT_TIMESTAMP - interval '30 days'),
(2, 'admin_john', 'j.doe@enterprise-platform.com', md5('john_secure_password_hash_2026'), true, 0, CURRENT_TIMESTAMP - interval '10 minutes', CURRENT_TIMESTAMP - interval '25 days', CURRENT_TIMESTAMP - interval '5 days'),
(3, 'analyst_sarah', 's.smith@enterprise-platform.com', md5('sarah_analyst_hash_2026'), true, 0, CURRENT_TIMESTAMP - interval '1 hour', CURRENT_TIMESTAMP - interval '20 days', CURRENT_TIMESTAMP - interval '12 days'),
(4, 'sales_mark', 'm.johnson@enterprise-platform.com', md5('mark_sales_hash_2026'), true, 0, CURRENT_TIMESTAMP - interval '4 hours', CURRENT_TIMESTAMP - interval '15 days', CURRENT_TIMESTAMP - interval '2 days');

INSERT INTO db_organizations (org_id, legal_name, trade_name, tax_identifier, registration_number, headquarters_address, billing_email, is_tax_exempt, annual_revenue_currency, established_on, created_at, updated_at)
VALUES
(101, 'Global Conglomerate Industries Inc.', 'Global Dynamics', 'US-998877665-A', 'REG-10928374', '100 Innovation Way, Suite 400, Tech City, CA 94016', 'finance@globaldynamics.io', false, 'USD', '2010-05-15', CURRENT_TIMESTAMP - interval '100 days', CURRENT_TIMESTAMP - interval '100 days'),
(102, 'Sovereign Logistics Group Ltd.', 'Sovereign Shipping', 'UK-GB123456789', 'REG-88273619', 'Warehouse 12, Portside Road, Southampton, UK', 'billing@sovereignlogistics.co.uk', false, 'GBP', '2015-09-01', CURRENT_TIMESTAMP - interval '80 days', CURRENT_TIMESTAMP - interval '80 days');

INSERT INTO db_departments (dept_id, org_id, department_name, cost_center_code, manager_id, budget_allocated, is_operational, created_at, updated_at)
VALUES
(201, 101, 'Executive Operations', 'CC-EXEC-001', NULL, 15000000.0000, true, CURRENT_TIMESTAMP - interval '95 days', CURRENT_TIMESTAMP - interval '95 days'),
(202, 101, 'Research and Development', 'CC-RND-502', NULL, 8500000.0000, true, CURRENT_TIMESTAMP - interval '95 days', CURRENT_TIMESTAMP - interval '95 days'),
(203, 101, 'Global Sales and Distribution', 'CC-SLS-109', NULL, 6200000.0000, true, CURRENT_TIMESTAMP - interval '95 days', CURRENT_TIMESTAMP - interval '95 days');

INSERT INTO db_employees (emp_id, user_id, dept_id, first_name, last_name, employee_role, salary_amount, hire_date, termination_date, emergency_contact_json, created_at, updated_at)
VALUES
(301, 2, 201, 'John', 'Doe', 'Chief Executive Officer', 245000.00, '2012-01-10', NULL, '{"primary": {"name": "Jane Doe", "relationship": "Spouse", "phone": "+1-555-0199"}}', CURRENT_TIMESTAMP - interval '90 days', CURRENT_TIMESTAMP - interval '90 days'),
(302, 3, 202, 'Sarah', 'Smith', 'Lead Research Analyst', 135000.00, '2016-04-15', NULL, '{"primary": {"name": "Robert Smith", "relationship": "Parent", "phone": "+1-555-0144"}}', CURRENT_TIMESTAMP - interval '85 days', CURRENT_TIMESTAMP - interval '85 days'),
(303, 4, 203, 'Mark', 'Johnson', 'Senior Account Executive', 95000.00, '2018-11-01', NULL, '{"primary": {"name": "Emily Johnson", "relationship": "Spouse", "phone": "+1-555-0122"}}', CURRENT_TIMESTAMP - interval '80 days', CURRENT_TIMESTAMP - interval '80 days');

UPDATE db_departments SET manager_id = 301 WHERE dept_id = 201;
UPDATE db_departments SET manager_id = 302 WHERE dept_id = 202;
UPDATE db_departments SET manager_id = 303 WHERE dept_id = 203;

INSERT INTO db_customers (customer_id, org_id, contact_first_name, contact_last_name, company_name, customer_email, customer_phone, credit_limit, is_preferred_partner, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, created_at, updated_at)
VALUES
(401, 102, 'Alice', 'Vance', 'Sovereign Logistics Group Ltd.', 'a.vance@sovereignlogistics.co.uk', '+44-20-7946-0192', 500000.00, true, 'Warehouse 12, Portside Road', 'Southampton', 'Hampshire', 'SO14 3XF', 'United Kingdom', CURRENT_TIMESTAMP - interval '70 days', CURRENT_TIMESTAMP - interval '70 days'),
(402, NULL, 'Bob', 'Miller', NULL, 'bob.miller@freemail.net', '+1-555-0155', 5000.00, false, '742 Evergreen Terrace', 'Springfield', 'OR', '97477', 'United States', CURRENT_TIMESTAMP - interval '60 days', CURRENT_TIMESTAMP - interval '60 days');

INSERT INTO db_products (product_id, sku, product_name, product_description, unit_price, wholesale_cost, weight_kg, dimensions_lwh, is_discontinued, minimum_stock_level, tax_category, metadata_json, created_at, updated_at)
VALUES
(501, 'SKU-QUANTUM-001', 'Quantum Computing Core v4', 'Cryogenically cooled processing unit optimized for sub-nanosecond qubit manipulation.', 85000.0000, 42000.0000, 14.500, '45cm x 45cm x 60cm', false, 2, 'HIGH_TECH', '{"hazmat": false, "cooling_required": "liquid_helium", "eccn": "5A002"}', CURRENT_TIMESTAMP - interval '50 days', CURRENT_TIMESTAMP - interval '50 days'),
(502, 'SKU-OPTICS-992', 'Fiber Optic Transceiver 800G', 'Ultra-dense multi-mode transceiver for enterprise network backbones.', 1250.0000, 680.0000, 0.150, '12cm x 3cm x 1cm', false, 50, 'STANDARD', '{"warranty_months": 36, "interface": "QSFP-DD"}', CURRENT_TIMESTAMP - interval '50 days', CURRENT_TIMESTAMP - interval '50 days'),
(503, 'SKU-GRAPH-882', 'Neural Accelerator Node G80', 'Dedicated AI/ML execution module with 256GB unified memory architecture.', 24000.0000, 11500.0000, 4.200, '30cm x 15cm x 8cm', false, 10, 'HIGH_TECH', '{"tpd_watts": 450, "form_factor": "PCIe Gen5"}', CURRENT_TIMESTAMP - interval '50 days', CURRENT_TIMESTAMP - interval '50 days');

INSERT INTO db_inventory (inventory_id, product_id, warehouse_location, quantity_on_hand, quantity_reserved, quantity_on_order, last_stock_take_at, created_at, updated_at)
VALUES
(601, 501, 'WH-A-ROW-04-BIN-12', 5, 1, 2, CURRENT_TIMESTAMP - interval '5 days', CURRENT_TIMESTAMP - interval '45 days', CURRENT_TIMESTAMP - interval '5 days'),
(602, 502, 'WH-B-ROW-11-BIN-45', 120, 24, 200, CURRENT_TIMESTAMP - interval '5 days', CURRENT_TIMESTAMP - interval '45 days', CURRENT_TIMESTAMP - interval '5 days'),
(603, 503, 'WH-A-ROW-02-BIN-01', 18, 4, 15, CURRENT_TIMESTAMP - interval '5 days', CURRENT_TIMESTAMP - interval '45 days', CURRENT_TIMESTAMP - interval '5 days');

INSERT INTO db_orders (order_id, customer_id, sales_rep_id, order_date, order_status, total_amount, discount_amount, tax_amount, shipping_method, shipping_cost, estimated_delivery_date, actual_delivery_date, payment_status, billing_address_street, billing_address_city, billing_address_state, billing_address_postal_code, billing_address_country, created_at, updated_at)
VALUES
(
    701, 
    401, 
    303, 
    CURRENT_TIMESTAMP - interval '10 days', 
    'PROCESSING', 
    ( (85000.0000 * 1) + (1250.0000 * 8) ) - 5000.0000 + ( ( ( (85000.0000 * 1) + (1250.0000 * 8) ) - 5000.0000 ) * 0.20 ), 
    5000.0000, 
    ( ( ( (85000.0000 * 1) + (1250.0000 * 8) ) - 5000.0000 ) * 0.20 ), 
    'Priority Air Freight', 
    450.00, 
    (CURRENT_TIMESTAMP + interval '5 days')::date, 
    NULL, 
    'PARTIALLY_PAID', 
    'Warehouse 12, Portside Road', 
    'Southampton', 
    'Hampshire', 
    'SO14 3XF', 
    'United Kingdom', 
    CURRENT_TIMESTAMP - interval '10 days', 
    CURRENT_TIMESTAMP - interval '10 days'
),
(
    702, 
    402, 
    303, 
    CURRENT_TIMESTAMP - interval '3 days', 
    'COMPLETED', 
    ( (1250.0000 * 2) ) - 0.0000 + ( ( (1250.0000 * 2) ) * 0.08 ), 
    0.0000, 
    ( ( (1250.0000 * 2) ) * 0.08 ), 
    'Standard Ground', 
    15.00, 
    (CURRENT_TIMESTAMP - interval '1 day')::date, 
    (CURRENT_TIMESTAMP - interval '1 day')::date, 
    'PAID', 
    '742 Evergreen Terrace', 
    'Springfield', 
    'OR', 
    '97477', 
    'United States', 
    CURRENT_TIMESTAMP - interval '3 days', 
    CURRENT_TIMESTAMP - interval '1 day'
);

INSERT INTO db_order_items (order_item_id, order_id, product_id, quantity_ordered, unit_price_charged, discount_applied, tax_rate_applied, item_total_amount, fulfillment_status, created_at, updated_at)
VALUES
(
    801, 
    701, 
    501, 
    1, 
    85000.0000, 
    5000.0000, 
    0.2000, 
    (1 * 85000.0000 - 5000.0000) * 1.2000, 
    'PENDING', 
    CURRENT_TIMESTAMP - interval '10 days', 
    CURRENT_TIMESTAMP - interval '10 days'
),
(
    802, 
    701, 
    502, 
    8, 
    1250.0000, 
    0.0000, 
    0.2000, 
    (8 * 1250.0000) * 1.2000, 
    'FULFILLED', 
    CURRENT_TIMESTAMP - interval '10 days', 
    CURRENT_TIMESTAMP - interval '8 days'
),
(
    803, 
    702, 
    502, 
    2, 
    1250.0000, 
    0.0000, 
    0.0800, 
    (2 * 1250.0000) * 1.0800, 
    'FULFILLED', 
    CURRENT_TIMESTAMP - interval '3 days', 
    CURRENT_TIMESTAMP - interval '1 day'
);

INSERT INTO db_transactions (transaction_id, order_id, payment_gateway_reference, transaction_type, transaction_status, amount, currency_code, error_message, processed_at, created_at, updated_at)
VALUES
(
    901, 
    701, 
    'TXN-99283-AMEX', 
    'AUTHORIZATION', 
    'APPROVED', 
    100000.0000, 
    'USD', 
    NULL, 
    CURRENT_TIMESTAMP - interval '10 days', 
    CURRENT_TIMESTAMP - interval '10 days', 
    CURRENT_TIMESTAMP - interval '10 days'
),
(
    902, 
    702, 
    'TXN-88123-VISA', 
    'CHARGE', 
    'SUCCESS', 
    2715.0000, 
    'USD', 
    NULL, 
    CURRENT_TIMESTAMP - interval '3 days', 
    CURRENT_TIMESTAMP - interval '3 days', 
    CURRENT_TIMESTAMP - interval '3 days'
);

INSERT INTO db_audit_logs (audit_log_id, acting_user_id, action_performed, target_table, target_row_id, old_values_json, new_values_json, ip_address_override, user_agent, created_at)
VALUES
(
    1001, 
    1, 
    'INITIAL_SYSTEM_PROVISIONING', 
    'db_users', 
    1, 
    '{}', 
    '{"user_id": 1, "username": "system_root"}', 
    '127.0.0.1', 
    'InternalMigrationDaemon/1.0.0', 
    CURRENT_TIMESTAMP - interval '30 days'
),
(
    1002, 
    2, 
    'ORDER_STATUS_TRANSITION_COMPLETED', 
    'db_orders', 
    702, 
    '{"order_status": "PROCESSING"}', 
    '{"order_status": "COMPLETED"}', 
    '192.168.10.45', 
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36', 
    CURRENT_TIMESTAMP - interval '1 day'
);