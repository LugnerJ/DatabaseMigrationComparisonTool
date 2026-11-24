DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS inventory_adjustment;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS account_user;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    display_name varchar(160) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    status varchar(20) NOT NULL DEFAULT 'active',
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_status_ck CHECK (status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE account_user (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    username varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    password_digest varchar(255) NOT NULL,
    given_name varchar(100) NOT NULL,
    family_name varchar(100) NOT NULL,
    user_status varchar(20) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, username),
    UNIQUE (organization_id, email),
    CONSTRAINT account_user_status_ck CHECK (user_status IN ('active', 'locked', 'disabled'))
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_number varchar(50) NOT NULL,
    company_name varchar(200),
    given_name varchar(100),
    family_name varchar(100),
    email varchar(320),
    phone varchar(40),
    customer_status varchar(20) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    created_by bigint REFERENCES account_user (user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_status_ck CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customer_credit_limit_ck CHECK (credit_limit >= 0)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type varchar(20) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_1),
    CONSTRAINT customer_address_type_ck CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_ck CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    warehouse_code varchar(30) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    address_id bigint REFERENCES customer_address (address_id),
    manager_user_id bigint REFERENCES account_user (user_id),
    warehouse_status varchar(20) NOT NULL DEFAULT 'operational',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, warehouse_code),
    CONSTRAINT warehouse_status_ck CHECK (warehouse_status IN ('operational', 'maintenance', 'closed'))
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    description text,
    unit_of_measure varchar(20) NOT NULL DEFAULT 'each',
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    product_status varchar(20) NOT NULL DEFAULT 'active',
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku),
    CONSTRAINT product_price_ck CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_ck CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_status_ck CHECK (product_status IN ('active', 'inactive', 'discontinued'))
);

CREATE TABLE tag (
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    tag_name varchar(80) NOT NULL,
    tag_color varchar(20),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, tag_name)
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL REFERENCES product (product_id),
    tag_id bigint NOT NULL REFERENCES tag (tag_id),
    assigned_by bigint REFERENCES account_user (user_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    quantity_on_hand numeric(16,3) NOT NULL DEFAULT 0,
    quantity_reserved numeric(16,3) NOT NULL DEFAULT 0,
    reorder_level numeric(16,3) NOT NULL DEFAULT 0,
    reorder_quantity numeric(16,3) NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (warehouse_id, product_id),
    CONSTRAINT inventory_quantity_ck CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_reserved_ck CHECK (quantity_reserved >= 0 AND quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_reorder_level_ck CHECK (reorder_level >= 0),
    CONSTRAINT inventory_reorder_quantity_ck CHECK (reorder_quantity >= 0)
);

CREATE TABLE inventory_adjustment (
    adjustment_id bigserial PRIMARY KEY,
    inventory_id bigint NOT NULL REFERENCES inventory (inventory_id),
    adjusted_by bigint NOT NULL REFERENCES account_user (user_id),
    quantity_delta numeric(16,3) NOT NULL,
    reason_code varchar(40) NOT NULL,
    reason_detail text,
    adjusted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_adjustment_reason_ck CHECK (reason_code IN ('receipt', 'shipment', 'count', 'damage', 'correction', 'return'))
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0,
    grand_total numeric(14,2) NOT NULL DEFAULT 0,
    placed_by bigint REFERENCES account_user (user_id),
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, order_number),
    CONSTRAINT customer_order_status_ck CHECK (order_status IN ('draft', 'submitted', 'approved', 'fulfilled', 'cancelled')),
    CONSTRAINT customer_order_amounts_ck CHECK (subtotal >= 0 AND tax_total >= 0 AND shipping_total >= 0 AND grand_total >= 0),
    CONSTRAINT customer_order_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    quantity numeric(16,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id),
    CONSTRAINT order_item_quantity_ck CHECK (quantity > 0),
    CONSTRAINT order_item_price_ck CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_ck CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_ck CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_ck CHECK (line_total >= 0)
);

CREATE TABLE payment (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    processed_at timestamptz,
    processor_response json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_method_ck CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT payment_status_ck CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_ck CHECK (amount > 0)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    order_id bigint REFERENCES customer_order (order_id),
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'open',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    balance_due numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_status_ck CHECK (invoice_status IN ('draft', 'open', 'paid', 'void', 'overdue')),
    CONSTRAINT invoice_dates_ck CHECK (due_date >= issue_date),
    CONSTRAINT invoice_amounts_ck CHECK (subtotal >= 0 AND tax_total >= 0 AND total_amount >= 0 AND balance_due >= 0)
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    product_id bigint REFERENCES product (product_id),
    description varchar(300) NOT NULL,
    quantity numeric(16,3) NOT NULL DEFAULT 1,
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_quantity_ck CHECK (quantity > 0),
    CONSTRAINT invoice_line_amounts_ck CHECK (unit_price >= 0 AND tax_amount >= 0 AND line_total >= 0)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    shipment_number varchar(70) NOT NULL UNIQUE,
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    carrier_name varchar(100),
    tracking_number varchar(150),
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_ck CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_dates_ck CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL)
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment (shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_item (order_item_id),
    quantity numeric(16,3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_ck CHECK (quantity > 0)
);

CREATE TABLE application_setting (
    setting_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    setting_key varchar(120) NOT NULL,
    setting_value text,
    is_secret boolean NOT NULL DEFAULT false,
    updated_by bigint REFERENCES account_user (user_id),
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, setting_key)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id),
    actor_user_id bigint REFERENCES account_user (user_id),
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_payload json,
    request_id uuid,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_organization_status_idx
    ON customer (organization_id, customer_status);

CREATE INDEX customer_email_idx
    ON customer (email);

CREATE INDEX account_user_organization_status_idx
    ON account_user (organization_id, user_status);

CREATE INDEX product_organization_status_idx
    ON product (organization_id, product_status);

CREATE INDEX inventory_product_idx
    ON inventory (product_id);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status);

CREATE INDEX customer_order_created_at_idx
    ON customer_order (created_at);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status);

CREATE INDEX audit_event_organization_occurred_idx
    ON audit_event (organization_id, occurred_at);

REVOKE ALL ON TABLE organization FROM PUBLIC;
REVOKE ALL ON TABLE account_user FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE tag FROM PUBLIC;
REVOKE ALL ON TABLE product_tag FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE inventory_adjustment FROM PUBLIC;
REVOKE ALL ON TABLE customer_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE payment FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON organization, customer, customer_address, warehouse, product, tag, product_tag, inventory, inventory_adjustment, customer_order, order_item, payment, invoice, invoice_line, shipment, shipment_item, application_setting, audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON customer, customer_address, product, tag, product_tag, inventory, inventory_adjustment, customer_order, order_item, payment, invoice, invoice_line, shipment, shipment_item, application_setting TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON organization, account_user, customer, customer_address, warehouse, product, tag, product_tag, inventory, inventory_adjustment, customer_order, order_item, payment, invoice, invoice_line, shipment, shipment_item, application_setting, audit_event TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;