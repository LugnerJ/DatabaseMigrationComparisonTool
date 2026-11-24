DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS readonly_user;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;

CREATE ROLE readonly_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamp with time zone,
    notes text,
    UNIQUE (external_reference),
    UNIQUE (email)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL DEFAULT 'shipping',
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON DELETE CASCADE
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    contact_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    opened_at date NOT NULL DEFAULT CURRENT_DATE,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (warehouse_code)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120) NOT NULL,
    unit_of_measure varchar(30) NOT NULL DEFAULT 'each',
    unit_price numeric(14,2) NOT NULL DEFAULT 0.00,
    cost_price numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    reorder_level numeric(14,3) NOT NULL DEFAULT 0.000,
    active boolean NOT NULL DEFAULT true,
    discontinued_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (sku)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(60) NOT NULL,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    billing_address_id bigint,
    shipping_address_id bigint,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_number),
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (address_id)
        ON DELETE SET NULL,
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (address_id)
        ON DELETE SET NULL
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1.000,
    unit_price numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL DEFAULT 0.00,
    item_description varchar(500),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, item_position),
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON DELETE RESTRICT
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_id bigint,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(40) NOT NULL DEFAULT 'issued',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0.00,
    balance_due numeric(14,2) NOT NULL DEFAULT 0.00,
    paid_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_number),
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON DELETE SET NULL
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_position integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1.000,
    unit_price numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_position),
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON DELETE SET NULL
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160),
    carrier_name varchar(100),
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    shipping_method varchar(80) NOT NULL DEFAULT 'standard',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    estimated_delivery_date date,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0.00,
    recipient_name varchar(240) NOT NULL,
    delivery_address text NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id)
        ON DELETE RESTRICT
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 0.000,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES order_item (order_item_id)
        ON DELETE RESTRICT
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    event_type varchar(80) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_timestamp timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(160),
    source_application varchar(120),
    old_values text,
    new_values text,
    event_description text
);

CREATE INDEX customer_email_idx
    ON customer (email);

CREATE INDEX customer_status_created_idx
    ON customer (status, created_at DESC);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_category_active_idx
    ON product (product_category, active);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_placed_idx
    ON customer_order (order_status, placed_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX invoice_customer_date_idx
    ON invoice (customer_id, invoice_date DESC);

CREATE INDEX invoice_status_due_date_idx
    ON invoice (invoice_status, due_date);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_tracking_idx
    ON shipment (tracking_number);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_id, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON customer TO readonly_user;
GRANT SELECT ON customer_address TO readonly_user;
GRANT SELECT ON warehouse TO readonly_user;
GRANT SELECT ON product TO readonly_user;
GRANT SELECT ON customer_order TO readonly_user;
GRANT SELECT ON order_item TO readonly_user;
GRANT SELECT ON invoice TO readonly_user;
GRANT SELECT ON invoice_line TO readonly_user;
GRANT SELECT ON shipment TO readonly_user;
GRANT SELECT ON shipment_item TO readonly_user;
GRANT SELECT ON audit_event TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_user;
GRANT SELECT, INSERT, UPDATE ON warehouse TO application_user;
GRANT SELECT, INSERT, UPDATE ON product TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON invoice TO application_user;
GRANT SELECT, INSERT, UPDATE ON invoice_line TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO application_user;
GRANT SELECT, INSERT ON audit_event TO application_user;

GRANT SELECT ON customer TO reporting_user;
GRANT SELECT ON customer_order TO reporting_user;
GRANT SELECT ON order_item TO reporting_user;
GRANT SELECT ON product TO reporting_user;
GRANT SELECT ON invoice TO reporting_user;
GRANT SELECT ON invoice_line TO reporting_user;
GRANT SELECT ON shipment TO reporting_user;
GRANT SELECT ON shipment_item TO reporting_user;
GRANT SELECT ON warehouse TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
REVOKE ALL ON audit_event FROM reporting_user;
GRANT SELECT ON audit_event TO reporting_user;
 REVOKE ALL ON SCHEMA public FROM readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;