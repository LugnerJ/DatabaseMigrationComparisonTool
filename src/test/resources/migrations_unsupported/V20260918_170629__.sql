DROP FUNCTION IF EXISTS calculate_line_total(numeric, numeric, numeric, numeric);
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS account_users;
DROP INDEX IF EXISTS idx_audit_events_entity;
DROP INDEX IF EXISTS idx_payment_transactions_invoice;
DROP INDEX IF EXISTS idx_shipment_items_product;
DROP INDEX IF EXISTS idx_shipments_customer;
DROP INDEX IF EXISTS idx_invoice_items_product;
DROP INDEX IF EXISTS idx_invoices_customer;
DROP INDEX IF EXISTS idx_product_tags_tag;
DROP INDEX IF EXISTS idx_product_tags_product;
DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_warehouse_stock_product;
DROP INDEX IF EXISTS idx_warehouse_stock_warehouse;
DROP INDEX IF EXISTS idx_customer_addresses_customer;
DROP INDEX IF EXISTS idx_customers_email;
DROP ROLE IF EXISTS app_api_user;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;
CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE USER app_api_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE account_users (
    user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    user_status VARCHAR(30) NOT NULL DEFAULT 'active',
    locale_code VARCHAR(20) NOT NULL DEFAULT 'en-US',
    time_zone_name VARCHAR(100) NOT NULL DEFAULT 'UTC',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_users_status_chk CHECK (user_status IN ('active', 'suspended', 'invited', 'closed')),
    CONSTRAINT account_users_email_chk CHECK (position('@' IN email) > 1),
    CONSTRAINT account_users_display_name_chk CHECK (length(btrim(display_name)) >= 2)
);
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    trading_name VARCHAR(240),
    primary_email VARCHAR(320),
    primary_phone VARCHAR(40),
    customer_status VARCHAR(30) NOT NULL DEFAULT 'prospect',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    created_by BIGINT REFERENCES account_users(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_chk CHECK (customer_status IN ('prospect', 'active', 'on_hold', 'closed')),
    CONSTRAINT customers_credit_limit_chk CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_chk CHECK (preferred_currency ~ '^[A-Z]{3}$')
);
CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type VARCHAR(20) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region_code VARCHAR(80),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_chk CHECK (address_type IN ('billing', 'shipping', 'registered')),
    CONSTRAINT customer_addresses_country_chk CHECK (country_code ~ '^[A-Z]{2}$')
);
CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(30) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_id BIGINT REFERENCES customer_addresses(address_id),
    manager_user_id BIGINT REFERENCES account_users(user_id),
    warehouse_status VARCHAR(20) NOT NULL DEFAULT 'open',
    capacity_units BIGINT NOT NULL DEFAULT 0,
    opened_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_status_chk CHECK (warehouse_status IN ('open', 'closed', 'maintenance')),
    CONSTRAINT warehouses_capacity_chk CHECK (capacity_units >= 0)
);
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    product_category VARCHAR(100) NOT NULL,
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'unit',
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    product_status VARCHAR(20) NOT NULL DEFAULT 'active',
    reorder_level BIGINT NOT NULL DEFAULT 0,
    created_by BIGINT REFERENCES account_users(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_chk CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_status_chk CHECK (product_status IN ('active', 'inactive', 'discontinued')),
    CONSTRAINT products_reorder_level_chk CHECK (reorder_level >= 0)
);
CREATE TABLE tags (
    tag_id BIGSERIAL PRIMARY KEY,
    tag_name VARCHAR(80) NOT NULL UNIQUE,
    tag_description VARCHAR(240),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_name_chk CHECK (length(btrim(tag_name)) BETWEEN 2 AND 80)
);
CREATE TABLE product_tags (
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES tags(tag_id) ON DELETE CASCADE,
    assigned_by BIGINT REFERENCES account_users(user_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);
CREATE TABLE warehouse_stock (
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_on_hand BIGINT NOT NULL DEFAULT 0,
    quantity_reserved BIGINT NOT NULL DEFAULT 0,
    quantity_available BIGINT NOT NULL DEFAULT 0,
    bin_location VARCHAR(80),
    last_counted_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT warehouse_stock_on_hand_chk CHECK (quantity_on_hand >= 0),
    CONSTRAINT warehouse_stock_reserved_chk CHECK (quantity_reserved >= 0),
    CONSTRAINT warehouse_stock_available_chk CHECK (quantity_available >= 0),
    CONSTRAINT warehouse_stock_reservation_chk CHECK (quantity_reserved <= quantity_on_hand)
);
CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    invoice_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    billing_address_id BIGINT REFERENCES customer_addresses(address_id),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    invoice_status VARCHAR(25) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL DEFAULT CURRENT_DATE,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_by BIGINT REFERENCES account_users(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_chk CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_dates_chk CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_chk CHECK (subtotal_amount >= 0 AND discount_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0)
);
CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_line_uq UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_discount_chk CHECK (discount_rate >= 0 AND discount_rate <= 1),
    CONSTRAINT invoice_items_tax_chk CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT invoice_items_amounts_chk CHECK (line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0)
);
CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    shipment_number VARCHAR(60) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id),
    shipment_status VARCHAR(25) NOT NULL DEFAULT 'pending',
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    carrier_name VARCHAR(120),
    tracking_number VARCHAR(160),
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_by BIGINT REFERENCES account_users(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_chk CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipments_delivery_dates_chk CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);
CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity BIGINT NOT NULL,
    picked_quantity BIGINT NOT NULL DEFAULT 0,
    packed_quantity BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT shipment_items_picked_chk CHECK (picked_quantity >= 0 AND picked_quantity <= quantity),
    CONSTRAINT shipment_items_packed_chk CHECK (packed_quantity >= 0 AND packed_quantity <= picked_quantity)
);
CREATE TABLE payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id),
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(25) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_reference VARCHAR(180),
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_method_chk CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT payment_transactions_status_chk CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_chk CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$')
);
CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_user_id BIGINT REFERENCES account_users(user_id),
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    event_description TEXT NOT NULL,
    source_ip_text VARCHAR(64),
    event_data JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_type_chk CHECK (length(btrim(event_type)) >= 2),
    CONSTRAINT audit_events_entity_chk CHECK (length(btrim(entity_type)) >= 2),
    CONSTRAINT audit_events_id_chk CHECK (length(btrim(entity_id)) >= 1)
);
CREATE INDEX idx_customers_email ON customers (lower(primary_email));
CREATE INDEX idx_customer_addresses_customer ON customer_addresses (customer_id, address_type);
CREATE INDEX idx_warehouse_stock_warehouse ON warehouse_stock (warehouse_id, quantity_available);
CREATE INDEX idx_warehouse_stock_product ON warehouse_stock (product_id);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_product_tags_product ON product_tags (product_id);
CREATE INDEX idx_product_tags_tag ON product_tags (tag_id);
CREATE INDEX idx_invoices_customer ON invoices (customer_id, issue_date DESC);
CREATE INDEX idx_invoice_items_product ON invoice_items (product_id);
CREATE INDEX idx_shipments_customer ON shipments (customer_id, created_at DESC);
CREATE INDEX idx_shipment_items_product ON shipment_items (product_id);
CREATE INDEX idx_payment_transactions_invoice ON payment_transactions (invoice_id, created_at DESC);
CREATE INDEX idx_audit_events_entity ON audit_events (entity_type, entity_id, occurred_at DESC);
CREATE FUNCTION calculate_line_total(
    p_unit_price NUMERIC,
    p_quantity NUMERIC,
    p_discount NUMERIC,
    p_tax NUMERIC
)
RETURNS NUMERIC
LANGUAGE SQL
IMMUTABLE
RETURNS NULL ON NULL INPUT
AS $function$
    SELECT round(
        (
            p_unit_price
            * p_quantity
            * (
                1
                - greatest(
                    least(p_discount, 1::numeric),
                    0::numeric
                )
            )
        )
        * (
            1
            + greatest(
                p_tax,
                0::numeric
            )
        ),
        2
    )
$function$;
GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT EXECUTE ON FUNCTION calculate_line_total(numeric, numeric, numeric, numeric) TO app_owner;
GRANT SELECT, INSERT, UPDATE ON account_users, customers, customer_addresses, invoices, invoice_items, shipments, shipment_items, payment_transactions, audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products, tags, product_tags, warehouses, warehouse_stock TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT EXECUTE ON FUNCTION calculate_line_total(numeric, numeric, numeric, numeric) TO app_writer;
GRANT SELECT ON account_users, customers, customer_addresses, products, tags, product_tags, warehouses, warehouse_stock, invoices, invoice_items, shipments, shipment_items, payment_transactions, audit_events TO app_readonly;
GRANT EXECUTE ON FUNCTION calculate_line_total(numeric, numeric, numeric, numeric) TO app_readonly;
GRANT app_writer TO app_api_user;
GRANT app_readonly TO app_reporting_user;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;