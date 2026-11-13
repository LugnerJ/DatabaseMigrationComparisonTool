DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;

CREATE SCHEMA app_core;

CREATE TABLE app_core.countries (
    country_id BIGSERIAL PRIMARY KEY,
    iso_code CHAR(2) NOT NULL UNIQUE,
    iso3_code CHAR(3) NOT NULL UNIQUE,
    country_name VARCHAR(120) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT countries_iso_code_format_chk CHECK (
        iso_code = UPPER(iso_code)
        AND iso3_code = UPPER(iso3_code)
        AND LENGTH(TRIM(country_name)) >= 2
    )
);

CREATE TABLE app_core.regions (
    region_id BIGSERIAL PRIMARY KEY,
    country_id BIGINT NOT NULL REFERENCES app_core.countries(country_id) ON DELETE CASCADE,
    region_code VARCHAR(12) NOT NULL,
    region_name VARCHAR(120) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT regions_country_code_uniq UNIQUE (country_id, region_code),
    CONSTRAINT regions_name_chk CHECK (LENGTH(TRIM(region_name)) >= 2)
);

CREATE TABLE app_core.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    country_id BIGINT NOT NULL REFERENCES app_core.countries(country_id) ON DELETE RESTRICT,
    region_id BIGINT REFERENCES app_core.regions(region_id) ON DELETE RESTRICT,
    line_1 VARCHAR(180) NOT NULL,
    line_2 VARCHAR(180),
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(32) NOT NULL,
    latitude NUMERIC(10,7),
    longitude NUMERIC(10,7),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_postal_code_chk CHECK (
        LENGTH(TRIM(postal_code)) BETWEEN 3 AND 32
        AND (
            POSITION(' ' IN TRIM(postal_code)) > 0
            OR postal_code = UPPER(postal_code)
            OR postal_code ~ '^[0-9A-Za-z\-]+$'
        )
    )
);

CREATE TABLE app_core.customer_tiers (
    tier_id BIGSERIAL PRIMARY KEY,
    tier_code VARCHAR(20) NOT NULL UNIQUE,
    tier_name VARCHAR(60) NOT NULL UNIQUE,
    discount_rate NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    annual_minimum NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_tiers_values_chk CHECK (
        discount_rate >= 0.00
        AND discount_rate <= 100.00
        AND annual_minimum >= 0.00
    )
);

CREATE TABLE app_core.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_customer_ref VARCHAR(64) NOT NULL UNIQUE,
    tier_id BIGINT NOT NULL REFERENCES app_core.customer_tiers(tier_id) ON DELETE RESTRICT,
    legal_name VARCHAR(220) NOT NULL,
    display_name VARCHAR(220) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(40),
    tax_identifier VARCHAR(40),
    billing_address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    current_balance NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_credit_values_chk CHECK (
        credit_limit >= 0.00
        AND current_balance >= -9999999999.99
        AND LENGTH(TRIM(legal_name)) >= 2
        AND LENGTH(TRIM(display_name)) >= 2
    )
);

CREATE TABLE app_core.customer_contacts (
    contact_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE CASCADE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(40),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contacts_name_chk CHECK (
        LENGTH(TRIM(first_name)) >= 1
        AND LENGTH(TRIM(last_name)) >= 1
    )
);

CREATE TABLE app_core.user_accounts (
    user_account_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES app_core.customers(customer_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_code VARCHAR(40) NOT NULL,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_accounts_security_chk CHECK (
        failed_login_count >= 0
        AND LENGTH(TRIM(username)) >= 4
        AND LENGTH(TRIM(password_hash)) >= 20
        AND role_code IN ('ADMIN', 'MANAGER', 'OPERATOR', 'AUDITOR', 'CUSTOMER')
    )
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(40) NOT NULL UNIQUE,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    unit_of_measure VARCHAR(20) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    reorder_threshold NUMERIC(14,3) NOT NULL DEFAULT 0.000,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_values_chk CHECK (
        LENGTH(TRIM(product_name)) >= 2
        AND LENGTH(TRIM(sku)) >= 3
        AND reorder_threshold >= 0.000
    )
);

CREATE TABLE app_core.product_prices (
    product_price_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE CASCADE,
    price_list_code VARCHAR(30) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    valid_from DATE NOT NULL,
    valid_to DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_prices_uniq UNIQUE (product_id, price_list_code, currency_code, valid_from),
    CONSTRAINT product_prices_dates_chk CHECK (
        unit_price >= 0.0000
        AND currency_code = UPPER(currency_code)
        AND (valid_to IS NULL OR valid_to >= valid_from)
    )
);

CREATE TABLE app_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(20) NOT NULL UNIQUE,
    warehouse_name VARCHAR(140) NOT NULL,
    address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_name_chk CHECK (
        LENGTH(TRIM(warehouse_code)) >= 2
        AND LENGTH(TRIM(warehouse_name)) >= 2
    )
);

CREATE TABLE app_core.inventory_batches (
    inventory_batch_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    batch_code VARCHAR(60) NOT NULL,
    quantity_on_hand NUMERIC(16,3) NOT NULL,
    quantity_reserved NUMERIC(16,3) NOT NULL DEFAULT 0.000,
    unit_cost NUMERIC(14,4) NOT NULL DEFAULT 0.0000,
    received_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_batches_uniq UNIQUE (warehouse_id, product_id, batch_code),
    CONSTRAINT inventory_batches_qty_chk CHECK (
        quantity_on_hand >= 0.000
        AND quantity_reserved >= 0.000
        AND quantity_reserved <= quantity_on_hand
        AND unit_cost >= 0.0000
    )
);

CREATE TABLE app_core.sales_orders (
    sales_order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    order_status VARCHAR(30) NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    requested_ship_date DATE,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_orders_status_chk CHECK (
        order_status IN ('DRAFT', 'CONFIRMED', 'ALLOCATED', 'SHIPPED', 'CANCELLED')
        AND subtotal_amount >= 0.00
        AND tax_amount >= 0.00
        AND discount_amount >= 0.00
        AND total_amount >= 0.00
        AND (requested_ship_date IS NULL OR requested_ship_date >= order_date)
    )
);

CREATE TABLE app_core.sales_order_items (
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES app_core.sales_orders(sales_order_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    warehouse_id BIGINT REFERENCES app_core.warehouses(warehouse_id) ON DELETE RESTRICT,
    ordered_quantity NUMERIC(16,3) NOT NULL,
    allocated_quantity NUMERIC(16,3) NOT NULL DEFAULT 0.000,
    unit_price NUMERIC(14,4) NOT NULL,
    discount_percent NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_items_uniq UNIQUE (sales_order_id, line_number),
    CONSTRAINT sales_order_items_values_chk CHECK (
        ordered_quantity > 0.000
        AND allocated_quantity >= 0.000
        AND allocated_quantity <= ordered_quantity
        AND unit_price >= 0.0000
        AND discount_percent >= 0.00
        AND discount_percent <= 100.00
        AND line_subtotal >= 0.00
        AND line_total >= 0.00
    )
);

CREATE TABLE app_core.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    invoice_number VARCHAR(40) NOT NULL UNIQUE,
    sales_order_id BIGINT REFERENCES app_core.sales_orders(sales_order_id) ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    invoice_status VARCHAR(30) NOT NULL,
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    balance_due NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_values_chk CHECK (
        invoice_status IN ('DRAFT', 'ISSUED', 'PARTIALLY_PAID', 'PAID', 'VOID')
        AND due_date >= invoice_date
        AND subtotal_amount >= 0.00
        AND tax_amount >= 0.00
        AND total_amount >= 0.00
        AND balance_due >= 0.00
    )
);

CREATE TABLE app_core.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    sales_order_item_id BIGINT REFERENCES app_core.sales_order_items(sales_order_item_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(16,3) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    tax_rate_percent NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_uniq UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_values_chk CHECK (
        quantity > 0.000
        AND unit_price >= 0.0000
        AND tax_rate_percent >= 0.00
        AND tax_rate_percent <= 100.00
        AND line_total >= 0.00
    )
);

CREATE TABLE app_core.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE RESTRICT,
    payment_reference VARCHAR(80) NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    paid_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_values_chk CHECK (
        amount >= 0.00
        AND currency_code = UPPER(currency_code)
        AND payment_method IN ('CARD', 'BANK_TRANSFER', 'CASH', 'WALLET', 'CREDIT_NOTE')
        AND transaction_status IN ('PENDING', 'AUTHORIZED', 'SETTLED', 'FAILED', 'CANCELLED', 'REFUNDED')
    )
);

CREATE TABLE app_core.audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_user_account_id BIGINT REFERENCES app_core.user_accounts(user_account_id) ON DELETE RESTRICT,
    actor_username VARCHAR(80) NOT NULL,
    source_module VARCHAR(60) NOT NULL,
    action_code VARCHAR(60) NOT NULL,
    entity_name VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    previous_value TEXT,
    new_value TEXT,
    metadata_text TEXT,
    severity_level VARCHAR(15) NOT NULL,
    ip_address_text VARCHAR(64),
    CONSTRAINT audit_logs_values_chk CHECK (
        severity_level IN ('TRACE', 'DEBUG', 'INFO', 'WARN', 'ERROR', 'FATAL')
        AND LENGTH(TRIM(actor_username)) >= 2
        AND LENGTH(TRIM(source_module)) >= 2
        AND LENGTH(TRIM(action_code)) >= 2
        AND LENGTH(TRIM(entity_name)) >= 2
    )
);

CREATE INDEX idx_regions_country_id ON app_core.regions(country_id);
CREATE INDEX idx_addresses_country_region ON app_core.addresses(country_id, region_id);
CREATE INDEX idx_customers_tier_active ON app_core.customers(tier_id, is_active);
CREATE INDEX idx_customer_contacts_customer_id ON app_core.customer_contacts(customer_id);
CREATE INDEX idx_user_accounts_customer_id ON app_core.user_accounts(customer_id);
CREATE INDEX idx_product_prices_product_validity ON app_core.product_prices(product_id, valid_from, valid_to);
CREATE INDEX idx_inventory_batches_lookup ON app_core.inventory_batches(warehouse_id, product_id);
CREATE INDEX idx_sales_orders_customer_date ON app_core.sales_orders(customer_id, order_date);
CREATE INDEX idx_sales_order_items_order_product ON app_core.sales_order_items(sales_order_id, product_id);
CREATE INDEX idx_invoices_customer_status ON app_core.invoices(customer_id, invoice_status);
CREATE INDEX idx_invoice_items_invoice_id ON app_core.invoice_items(invoice_id);
CREATE INDEX idx_payment_transactions_invoice_status ON app_core.payment_transactions(invoice_id, transaction_status);
CREATE INDEX idx_audit_logs_actor_time ON app_core.audit_logs(actor_username, event_time);

INSERT INTO app_core.customer_tiers (tier_code, tier_name, discount_rate, annual_minimum)
VALUES
('BRONZE', 'Bronze', 0.00, 0.00),
('SILVER', 'Silver', 2.50, 5000.00),
('GOLD', 'Gold', 5.00, 20000.00),
('PLATINUM', 'Platinum', 8.50, 75000.00);

INSERT INTO app_core.countries (iso_code, iso3_code, country_name, is_active)
VALUES
('US', 'USA', 'United States', TRUE),
('DE', 'DEU', 'Germany', TRUE),
('JP', 'JPN', 'Japan', TRUE);

INSERT INTO app_core.regions (country_id, region_code, region_name, is_active)
SELECT c.country_id, x.region_code, x.region_name, TRUE
FROM app_core.countries c
JOIN (
    VALUES
    ('US', 'CA', 'California'),
    ('US', 'NY', 'New York'),
    ('DE', 'BE', 'Berlin'),
    ('JP', '13', 'Tokyo')
) AS x(iso_code, region_code, region_name)
ON c.iso_code = x.iso_code;

INSERT INTO app_core.addresses (country_id, region_id, line_1, line_2, city, postal_code, latitude, longitude)
SELECT
    c.country_id,
    r.region_id,
    CASE
        WHEN c.iso_code = 'US' AND r.region_code = 'CA' THEN '100 Market Street'
        WHEN c.iso_code = 'US' AND r.region_code = 'NY' THEN '25 Madison Avenue'
        WHEN c.iso_code = 'DE' THEN 'Unter den Linden 10'
        ELSE '1 Chiyoda'
    END,
    CASE
        WHEN c.iso_code = 'US' THEN 'Suite 500'
        WHEN c.iso_code = 'DE' THEN 'Gebaeude A, Etage 2'
        ELSE 'Floor 12, East Wing'
    END,
    CASE
        WHEN c.iso_code = 'US' AND r.region_code = 'CA' THEN 'San Francisco'
        WHEN c.iso_code = 'US' AND r.region_code = 'NY' THEN 'New York'
        WHEN c.iso_code = 'DE' THEN 'Berlin'
        ELSE 'Tokyo'
    END,
    CASE
        WHEN c.iso_code = 'US' AND r.region_code = 'CA' THEN '94105'
        WHEN c.iso_code = 'US' AND r.region_code = 'NY' THEN '10010'
        WHEN c.iso_code = 'DE' THEN '10117'
        ELSE '100-8111'
    END,
    CASE
        WHEN c.iso_code = 'US' AND r.region_code = 'CA' THEN 37.7894060
        WHEN c.iso_code = 'US' AND r.region_code = 'NY' THEN 40.7420540
        WHEN c.iso_code = 'DE' THEN 52.5170360
        ELSE 35.6851750
    END,
    CASE
        WHEN c.iso_code = 'US' AND r.region_code = 'CA' THEN -122.3945200
        WHEN c.iso_code = 'US' AND r.region_code = 'NY' THEN -73.9864690
        WHEN c.iso_code = 'DE' THEN 13.3888600
        ELSE 139.7527990
    END
FROM app_core.countries c
JOIN app_core.regions r ON r.country_id = c.country_id;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_reader, app_writer, app_auditor;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader, app_auditor;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_reader, app_auditor;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT app_reader TO app_writer;
GRANT app_reader TO app_admin;
GRANT app_writer TO app_admin;
GRANT app_auditor TO app_admin;