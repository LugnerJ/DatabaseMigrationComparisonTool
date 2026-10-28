DROP TABLE IF EXISTS activity_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS system_settings;

DROP ROLE IF EXISTS app_read_only;
DROP ROLE IF EXISTS app_read_write;

CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_settings (
    setting_key VARCHAR(150) PRIMARY KEY,
    setting_value TEXT NOT NULL,
    category VARCHAR(100) DEFAULT 'general' NOT NULL,
    is_secret BOOLEAN DEFAULT FALSE NOT NULL,
    last_modified_by VARCHAR(100) DEFAULT 'system' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    user_role VARCHAR(50) DEFAULT 'staff' NOT NULL,
    failed_login_count INT DEFAULT 0 NOT NULL,
    is_locked BOOLEAN DEFAULT FALSE NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_user_email_format CHECK (email_address LIKE '%@%.%'),
    CONSTRAINT chk_username_length CHECK (length(username) >= 5)
);

CREATE TABLE client_profiles (
    client_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(50),
    street_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_code VARCHAR(3) DEFAULT 'USA' NOT NULL,
    credit_limit NUMERIC(15,4) DEFAULT 5000.0000 NOT NULL,
    current_outstanding_balance NUMERIC(15,4) DEFAULT 0.0000 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_by_user UUID NOT NULL REFERENCES app_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_outstanding_balance CHECK (current_outstanding_balance >= 0.0000)
);

CREATE TABLE inventory_items (
    item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    cost_price NUMERIC(12,4) NOT NULL,
    retail_price NUMERIC(12,4) NOT NULL,
    units_in_stock INT DEFAULT 0 NOT NULL,
    units_on_order INT DEFAULT 0 NOT NULL,
    reorder_point INT DEFAULT 5 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_retail_vs_cost CHECK (retail_price >= cost_price),
    CONSTRAINT chk_stock_non_negative CHECK (units_in_stock >= 0),
    CONSTRAINT chk_on_order_non_negative CHECK (units_on_order >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    client_id UUID NOT NULL REFERENCES client_profiles(client_id),
    sales_rep_id UUID REFERENCES app_users(user_id),
    order_status VARCHAR(50) DEFAULT 'Draft' NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    net_amount NUMERIC(15,4) DEFAULT 0.0000 NOT NULL,
    tax_rate NUMERIC(6,4) DEFAULT 0.0825 NOT NULL,
    tax_amount NUMERIC(15,4) DEFAULT 0.0000 NOT NULL,
    gross_amount NUMERIC(15,4) DEFAULT 0.0000 NOT NULL,
    internal_comments TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_order_status CHECK (order_status IN ('Draft', 'Confirmed', 'Processing', 'Shipped', 'Completed', 'Cancelled'))
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    item_id UUID NOT NULL REFERENCES inventory_items(item_id),
    quantity_ordered INT NOT NULL,
    unit_price_at_sale NUMERIC(12,4) NOT NULL,
    discount_percentage NUMERIC(5,4) DEFAULT 0.0000 NOT NULL,
    item_net_total NUMERIC(15,4) NOT NULL,
    item_tax_total NUMERIC(15,4) NOT NULL,
    item_gross_total NUMERIC(15,4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_quantity_ordered_positive CHECK (quantity_ordered > 0),
    CONSTRAINT chk_discount_range CHECK (discount_percentage >= 0.0000 AND discount_percentage <= 1.0000)
);

CREATE TABLE payment_transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    payment_method VARCHAR(50) NOT NULL,
    external_reference VARCHAR(150),
    transaction_amount NUMERIC(15,4) NOT NULL,
    processing_fee NUMERIC(12,4) DEFAULT 0.0000 NOT NULL,
    is_cleared BOOLEAN DEFAULT FALSE NOT NULL,
    cleared_at TIMESTAMP WITH TIME ZONE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_transaction_amount CHECK (transaction_amount > 0.0000)
);

CREATE TABLE activity_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_username VARCHAR(100) NOT NULL,
    action_performed VARCHAR(150) NOT NULL,
    target_entity VARCHAR(100) NOT NULL,
    target_id UUID,
    previous_state TEXT,
    new_state TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX idx_app_users_username ON app_users (username);
CREATE INDEX idx_client_profiles_company ON client_profiles (company_name);
CREATE INDEX idx_inventory_items_sku ON inventory_items (product_sku);
CREATE INDEX idx_orders_client_id ON orders (client_id);
CREATE INDEX idx_orders_order_number ON orders (order_number);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_payment_transactions_order_id ON payment_transactions (order_id);
CREATE INDEX idx_activity_logs_logged_at ON activity_logs (logged_at);

INSERT INTO system_settings (setting_key, setting_value, category, is_secret, last_modified_by) VALUES
('sys.billing.default_tax_rate', '0.0825', 'billing', FALSE, 'setup_script'),
('sys.billing.invoice_prefix', 'INV-2024-', 'billing', FALSE, 'setup_script'),
('sys.security.max_login_attempts', '5', 'security', FALSE, 'setup_script'),
('sys.security.jwt_lifetime_seconds', '3600', 'security', FALSE, 'setup_script'),
('sys.gateway.api_endpoint', 'https://api.paymentgateway.com/v3/charge', 'gateway', FALSE, 'setup_script'),
('sys.gateway.api_key_encrypted', 'ENC_f83h74bfh384f7384hf73284hf', 'gateway', TRUE, 'setup_script'),
('sys.localization.company_country', 'USA', 'localization', FALSE, 'setup_script');

INSERT INTO app_users (user_id, username, email_address, password_hash, first_name, last_name, user_role) VALUES
('e3a99252-8700-47cb-92c4-f6eb07fb9bd2', 'admin_portal', 'portal.admin@internalcorp.local', 'sha256$60000$db$a6f9c98ef2e09ff7bc8e15db8118bc277cdb2d861d8a1c6a2879be588cf79a95', 'Super', 'Administrator', 'administrator'),
('f4789df5-6893-4959-9945-81678229b4fa', 'sales_mgr_01', 'clara.sales@internalcorp.local', 'sha256$60000$db$e920d0f7a93cd53d717f938006e8b4bb68bc93e981da4833be282fef11918384', 'Clara', 'Windsor', 'manager'),
('67a39b33-eb5e-4c74-9f86-cfdfef03d298', 'sales_rep_01', 'james.agent@internalcorp.local', 'sha256$60000$db$c6981cf003ea13221cfb6a37e1df2314bc3d59e38fcf8d0c1e8ef3841a182049', 'James', 'Kowalski', 'staff'),
('07b9ef08-360e-473d-9fde-dfc7b04ef88a', 'billing_user', 'finance.dept@internalcorp.local', 'sha256$60000$db$5789bc44f12ef32cb89d98e72e12af118bc228c234a9bcf3c11f7c81d3ee3845', 'Finance', 'Auditor', 'staff');

INSERT INTO client_profiles (client_id, company_name, tax_identifier, contact_email, contact_phone, street_address, city, state_province, postal_code, country_code, credit_limit, created_by_user) VALUES
('11d7ef6e-6c07-4bb1-a8bc-60312cb647a5', 'Stark Industries LLC', 'TX-99882211', 'pepper.potts@starkcorp.com', '+1-555-0100', '10880 Malibu Point', 'Malibu', 'CA', '90265', 'USA', 250000.0000, 'f4789df5-6893-4959-9945-81678229b4fa'),
('22d7ef6e-6c07-4bb1-a8bc-60312cb647a6', 'Wayne Enterprises', 'TX-11223344', 'lucius.fox@waynecorp.com', '+1-555-0150', '1007 Mountain Drive', 'Gotham City', 'NJ', '07001', 'USA', 500000.0000, '67a39b33-eb5e-4c74-9f86-cfdfef03d298'),
('33d7ef6e-6c07-4bb1-a8bc-60312cb647a7', 'Oscorp Technologies', 'TX-55443322', 'norman.osborn@oscorp.com', '+1-555-0222', '200 Park Avenue', 'New York', 'NY', '10166', 'USA', 120000.0000, '67a39b33-eb5e-4c74-9f86-cfdfef03d298'),
('44d7ef6e-6c07-4bb1-a8bc-60312cb647a8', 'LexCorp Industries', 'TX-88776655', 'lex.luthor@lexcorp.com', '+1-555-0300', 'Lex Tower, Metroparkway', 'Metropolis', 'DE', '19901', 'USA', 400000.0000, 'f4789df5-6893-4959-9945-81678229b4fa');

INSERT INTO inventory_items (item_id, product_sku, product_name, product_description, cost_price, retail_price, units_in_stock, units_on_order, reorder_point) VALUES
('a1bc8f04-87cf-49b9-87bd-2f6cf9cf4a42', 'SKU-IRON-MK85', 'Mark LXXXV Exosuit Component', 'Advanced nanotech armor housing element', 12000.0000, 18500.0000, 12, 5, 2),
('b2bc8f04-87cf-49b9-87bd-2f6cf9cf4a43', 'SKU-BAT-CHASSIS', 'Tactical Urban Vehicle Chassis', 'Reinforced chassis for high-impact protection vehicle constructs', 45000.0000, 68000.0000, 4, 2, 1),
('c3bc8f04-87cf-49b9-87bd-2f6cf9cf4a44', 'SKU-OS-REAGENT', 'Goblin Formula Reagent Block v4', 'Highly volatile bio-chemical structural compound base block', 850.0000, 1500.0000, 50, 20, 10),
('d4bc8f04-87cf-49b9-87bd-2f6cf9cf4a45', 'SKU-LEX-KRYPTON', 'Synthesized Green Isotope Sample', 'Heavy molecular mass radioactive transuranic synthetic isotope block', 7500.0000, 14000.0000, 15, 0, 3),
('e5bc8f04-87cf-49b9-87bd-2f6cf9cf4a46', 'SKU-GEN-COMP-01', 'Standard Microcontroller Array', 'Common logic processing unit for generic interface controllers', 45.0000, 85.0000, 500, 1000, 150);

INSERT INTO orders (order_id, order_number, client_id, sales_rep_id, order_status, net_amount, tax_rate, tax_amount, gross_amount, internal_comments)
VALUES (
    'd1fa291b-10f3-4700-be87-578fbcbf8d91',
    'SO-2024-0001',
    '11d7ef6e-6c07-4bb1-a8bc-60312cb647a5',
    'f4789df5-6893-4959-9945-81678229b4fa',
    'Confirmed',
    37850.0000,
    0.0825,
    3122.6250,
    40972.6250,
    'High priority structural supply order for Stark Industries Malibu residence rebuild.'
);

INSERT INTO order_items (order_item_id, order_id, item_id, quantity_ordered, unit_price_at_sale, discount_percentage, item_net_total, item_tax_total, item_gross_total)
VALUES
(
    gen_random_uuid(),
    'd1fa291b-10f3-4700-be87-578fbcbf8d91',
    'a1bc8f04-87cf-49b9-87bd-2f6cf9cf4a42',
    2,
    18500.0000,
    0.0000,
    37000.0000,
    (37000.0000 * 0.0825),
    (37000.0000 * 1.0825)
),
(
    gen_random_uuid(),
    'd1fa291b-10f3-4700-be87-578fbcbf8d91',
    'e5bc8f04-87cf-49b9-87bd-2f6cf9cf4a46',
    10,
    85.0000,
    0.0000,
    850.0000,
    (850.0000 * 0.0825),
    (850.0000 * 1.0825)
);

INSERT INTO orders (order_id, order_number, client_id, sales_rep_id, order_status, net_amount, tax_rate, tax_amount, gross_amount, internal_comments)
VALUES (
    'd2fa291b-10f3-4700-be87-578fbcbf8d92',
    'SO-2024-0002',
    '22d7ef6e-6c07-4bb1-a8bc-60312cb647a6',
    '67a39b33-eb5e-4c74-9f86-cfdfef03d298',
    'Processing',
    72250.0000,
    0.0825,
    (72250.0000 * 0.0825),
    (72250.0000 * 1.0825),
    'Special prototype development order. Confidentiality requested.'
);

INSERT INTO order_items (order_item_id, order_id, item_id, quantity_ordered, unit_price_at_sale, discount_percentage, item_net_total, item_tax_total, item_gross_total)
VALUES
(
    gen_random_uuid(),
    'd2fa291b-10f3-4700-be87-578fbcbf8d92',
    'b2bc8f04-87cf-49b9-87bd-2f6cf9cf4a43',
    1,
    68000.0000,
    0.0500,
    (1 * 68000.0000 * (1 - 0.0500)),
    ((1 * 68000.0000 * (1 - 0.0500)) * 0.0825),
    ((1 * 68000.0000 * (1 - 0.0500)) * 1.0825)
),
(
    gen_random_uuid(),
    'd2fa291b-10f3-4700-be87-578fbcbf8d92',
    'e5bc8f04-87cf-49b9-87bd-2f6cf9cf4a46',
    100,
    85.0000,
    0.1000,
    (100 * 85.0000 * (1 - 0.1000)),
    ((100 * 85.0000 * (1 - 0.1000)) * 0.0825),
    ((100 * 85.0000 * (1 - 0.1000)) * 1.0825)
);

UPDATE client_profiles
SET current_outstanding_balance = current_outstanding_balance + (
    SELECT COALESCE(SUM(gross_amount), 0.0000)
    FROM orders
    WHERE orders.client_id = client_profiles.client_id AND orders.order_status IN ('Confirmed', 'Processing')
)
WHERE client_id IN ('11d7ef6e-6c07-4bb1-a8bc-60312cb647a5', '22d7ef6e-6c07-4bb1-a8bc-60312cb647a6');

UPDATE inventory_items
SET units_in_stock = units_in_stock - (
    SELECT COALESCE(SUM(quantity_ordered), 0)
    FROM order_items
    WHERE order_items.item_id = inventory_items.item_id
)
WHERE item_id IN ('a1bc8f04-87cf-49b9-87bd-2f6cf9cf4a42', 'b2bc8f04-87cf-49b9-87bd-2f6cf9cf4a43', 'e5bc8f04-87cf-49b9-87bd-2f6cf9cf4a46');

INSERT INTO payment_transactions (transaction_id, order_id, payment_method, external_reference, transaction_amount, processing_fee, is_cleared, cleared_at, notes)
VALUES (
    gen_random_uuid(),
    'd1fa291b-10f3-4700-be87-578fbcbf8d91',
    'Wire Transfer',
    'FT-STRK-99831',
    40972.6250,
    15.0000,
    TRUE,
    CURRENT_TIMESTAMP,
    'Cleared through Chase Settlement portal.'
);

UPDATE client_profiles
SET current_outstanding_balance = current_outstanding_balance - 40972.6250
WHERE client_id = '11d7ef6e-6c07-4bb1-a8bc-60312cb647a5';

UPDATE orders
SET order_status = 'Completed',
    shipped_date = CURRENT_TIMESTAMP
WHERE order_id = 'd1fa291b-10f3-4700-be87-578fbcbf8d91';

INSERT INTO activity_logs (actor_username, action_performed, target_entity, target_id, previous_state, new_state)
VALUES
('sales_mgr_01', 'CREATE_ORDER', 'orders', 'd1fa291b-10f3-4700-be87-578fbcbf8d91', NULL, '{"order_status": "Confirmed", "gross_amount": 40972.625}'),
('sales_rep_01', 'CREATE_ORDER', 'orders', 'd2fa291b-10f3-4700-be87-578fbcbf8d92', NULL, '{"order_status": "Processing", "gross_amount": 78210.625}'),
('billing_user', 'PROCESS_PAYMENT', 'payment_transactions', 'd1fa291b-10f3-4700-be87-578fbcbf8d91', NULL, '{"is_cleared": true, "amount_paid": 40972.625}'),
('system', 'UPDATE_ORDER_STATUS', 'orders', 'd1fa291b-10f3-4700-be87-578fbcbf8d91', '{"status": "Confirmed"}', '{"status": "Completed"}');

GRANT SELECT ON system_settings TO app_read_only;
GRANT SELECT ON app_users TO app_read_only;
GRANT SELECT ON client_profiles TO app_read_only;
GRANT SELECT ON inventory_items TO app_read_only;
GRANT SELECT ON orders TO app_read_only;
GRANT SELECT ON order_items TO app_read_only;
GRANT SELECT ON payment_transactions TO app_read_only;
GRANT SELECT ON activity_logs TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON system_settings TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON client_profiles TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON activity_logs TO app_read_write;