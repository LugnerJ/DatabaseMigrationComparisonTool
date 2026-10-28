DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS purchase_order_line;
DROP TABLE IF EXISTS purchase_order;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_user;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;

CREATE ROLE application_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(250),
    tax_identifier VARCHAR(80),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_user (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    password_digest TEXT NOT NULL,
    user_status VARCHAR(30) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_user_username_key UNIQUE (organization_id, username),
    CONSTRAINT application_user_email_key UNIQUE (organization_id, email)
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    customer_number VARCHAR(60) NOT NULL,
    legal_name VARCHAR(250) NOT NULL,
    trading_name VARCHAR(250),
    email VARCHAR(320),
    telephone VARCHAR(80),
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    created_by BIGINT REFERENCES application_user (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_number_key UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_credit_limit_value CHECK (credit_limit >= 0)
);

CREATE TABLE customer_address (
    customer_address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer (customer_id),
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(250) NOT NULL,
    address_line_2 VARCHAR(250),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_key UNIQUE (customer_id, address_type)
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    warehouse_code VARCHAR(50) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(250) NOT NULL,
    address_line_2 VARCHAR(250),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_code_key UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    description TEXT,
    product_category VARCHAR(120),
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'each',
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    cost_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by BIGINT REFERENCES application_user (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_key UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_value CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_value CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_value CHECK (tax_rate >= 0)
);

CREATE TABLE tag (
    tag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    tag_name VARCHAR(100) NOT NULL,
    tag_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tag_name_key UNIQUE (organization_id, tag_name)
);

CREATE TABLE product_tag (
    product_id BIGINT NOT NULL REFERENCES product (product_id),
    tag_id BIGINT NOT NULL REFERENCES tag (tag_id),
    assigned_by BIGINT REFERENCES application_user (user_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE warehouse_stock (
    warehouse_id BIGINT NOT NULL REFERENCES warehouse (warehouse_id),
    product_id BIGINT NOT NULL REFERENCES product (product_id),
    quantity_on_hand NUMERIC(18,3) NOT NULL DEFAULT 0,
    quantity_reserved NUMERIC(18,3) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18,3) NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT warehouse_stock_quantity_value CHECK (quantity_on_hand >= 0),
    CONSTRAINT warehouse_stock_reserved_value CHECK (quantity_reserved >= 0),
    CONSTRAINT warehouse_stock_reorder_value CHECK (reorder_level >= 0)
);

CREATE TABLE purchase_order (
    purchase_order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    customer_id BIGINT NOT NULL REFERENCES customer (customer_id),
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(40) NOT NULL DEFAULT 'draft',
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_by DATE,
    shipping_address_id BIGINT REFERENCES customer_address (customer_address_id),
    subtotal NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_by BIGINT REFERENCES application_user (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT purchase_order_number_key UNIQUE (organization_id, order_number),
    CONSTRAINT purchase_order_subtotal_value CHECK (subtotal >= 0),
    CONSTRAINT purchase_order_tax_value CHECK (tax_total >= 0),
    CONSTRAINT purchase_order_total_value CHECK (grand_total >= 0)
);

CREATE TABLE purchase_order_line (
    purchase_order_line_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL REFERENCES purchase_order (purchase_order_id),
    product_id BIGINT NOT NULL REFERENCES product (product_id),
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT purchase_order_line_key UNIQUE (purchase_order_id, line_number),
    CONSTRAINT purchase_order_line_quantity_value CHECK (quantity > 0),
    CONSTRAINT purchase_order_line_price_value CHECK (unit_price >= 0),
    CONSTRAINT purchase_order_line_discount_value CHECK (discount_amount >= 0),
    CONSTRAINT purchase_order_line_tax_value CHECK (tax_amount >= 0)
);

CREATE TABLE payment_transaction (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL REFERENCES purchase_order (purchase_order_id),
    customer_id BIGINT NOT NULL REFERENCES customer (customer_id),
    transaction_reference VARCHAR(140) NOT NULL UNIQUE,
    transaction_type VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_name VARCHAR(100),
    provider_reference VARCHAR(160),
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_amount_value CHECK (amount > 0)
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL REFERENCES purchase_order (purchase_order_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouse (warehouse_id),
    shipment_number VARCHAR(100) NOT NULL UNIQUE,
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'prepared',
    carrier_name VARCHAR(150),
    tracking_number VARCHAR(180),
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_item (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipment (shipment_id),
    purchase_order_line_id BIGINT NOT NULL REFERENCES purchase_order_line (purchase_order_line_id),
    quantity NUMERIC(18,3) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_value CHECK (quantity > 0)
);

CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organization (organization_id),
    customer_id BIGINT NOT NULL REFERENCES customer (customer_id),
    purchase_order_id BIGINT REFERENCES purchase_order (purchase_order_id),
    invoice_number VARCHAR(100) NOT NULL,
    invoice_status VARCHAR(40) NOT NULL DEFAULT 'issued',
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    balance_due NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_key UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_subtotal_value CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_total_value CHECK (tax_total >= 0),
    CONSTRAINT invoice_total_value CHECK (total_amount >= 0),
    CONSTRAINT invoice_balance_value CHECK (balance_due >= 0)
);

CREATE TABLE invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoice (invoice_id),
    product_id BIGINT REFERENCES product (product_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(400) NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    CONSTRAINT invoice_line_key UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_value CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_value CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_value CHECK (tax_amount >= 0)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES organization (organization_id),
    actor_user_id BIGINT REFERENCES application_user (user_id),
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    event_description TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_address TEXT
);

CREATE INDEX customer_organization_status_idx
    ON customer (organization_id, status);

CREATE INDEX product_organization_active_idx
    ON product (organization_id, active);

CREATE INDEX purchase_order_customer_status_idx
    ON purchase_order (customer_id, order_status);

CREATE INDEX purchase_order_ordered_at_idx
    ON purchase_order (ordered_at);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status);

CREATE INDEX payment_transaction_order_idx
    ON payment_transaction (purchase_order_id, transaction_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier);

REVOKE ALL ON organization FROM PUBLIC;
REVOKE ALL ON application_user FROM PUBLIC;
REVOKE ALL ON customer FROM PUBLIC;
REVOKE ALL ON customer_address FROM PUBLIC;
REVOKE ALL ON warehouse FROM PUBLIC;
REVOKE ALL ON product FROM PUBLIC;
REVOKE ALL ON tag FROM PUBLIC;
REVOKE ALL ON product_tag FROM PUBLIC;
REVOKE ALL ON warehouse_stock FROM PUBLIC;
REVOKE ALL ON purchase_order FROM PUBLIC;
REVOKE ALL ON purchase_order_line FROM PUBLIC;
REVOKE ALL ON payment_transaction FROM PUBLIC;
REVOKE ALL ON shipment FROM PUBLIC;
REVOKE ALL ON shipment_item FROM PUBLIC;
REVOKE ALL ON invoice FROM PUBLIC;
REVOKE ALL ON invoice_line FROM PUBLIC;
REVOKE ALL ON audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON organization, customer, customer_address, warehouse, product, tag, product_tag, warehouse_stock, purchase_order, purchase_order_line, payment_transaction, shipment, shipment_item, invoice, invoice_line, audit_event TO application_reader;
GRANT SELECT ON organization, customer, customer_address, warehouse, product, tag, product_tag, warehouse_stock, purchase_order, purchase_order_line, payment_transaction, shipment, shipment_item, invoice, invoice_line, audit_event TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON organization, application_user, customer, customer_address, warehouse, product, tag, product_tag, warehouse_stock, purchase_order, purchase_order_line, payment_transaction, shipment, shipment_item, invoice, invoice_line, audit_event TO application_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

GRANT application_reader TO application_writer;
GRANT application_reader TO reporting_user;