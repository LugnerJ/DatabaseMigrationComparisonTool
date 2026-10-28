DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP INDEX IF EXISTS products_department_idx;
DROP INDEX IF EXISTS products_active_name_idx;
DROP INDEX IF EXISTS customers_status_idx;
DROP INDEX IF EXISTS customers_email_idx;
DROP INDEX IF EXISTS invoices_customer_date_idx;
DROP INDEX IF EXISTS invoices_status_due_date_idx;
DROP INDEX IF EXISTS invoice_items_product_idx;
DROP INDEX IF EXISTS shipments_customer_status_idx;
DROP INDEX IF EXISTS shipments_tracking_idx;
DROP INDEX IF EXISTS audit_events_entity_time_idx;
DROP INDEX IF EXISTS audit_events_actor_time_idx;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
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

CREATE TABLE departments (
    department_id bigint PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    manager_name varchar(180),
    annual_budget numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_budget_nonnegative CHECK (annual_budget >= 0),
    CONSTRAINT departments_code_normalized CHECK (department_code = upper(department_code))
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    customer_number varchar(48) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    trading_name varchar(240),
    email_address varchar(320) NOT NULL,
    telephone_number varchar(48),
    billing_address text NOT NULL,
    shipping_address text,
    tax_identifier varchar(80),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customers_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customers_account_status_valid CHECK (
        account_status IN ('active', 'suspended', 'closed', 'prospect')
    ),
    CONSTRAINT customers_currency_valid CHECK (
        preferred_currency ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    department_id bigint NOT NULL,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    quantity_on_hand numeric(18,3) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,3) NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_department_fk FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT products_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid CHECK (cost_price >= 0),
    CONSTRAINT products_quantity_valid CHECK (quantity_on_hand >= 0),
    CONSTRAINT products_reorder_threshold_valid CHECK (reorder_threshold >= 0)
);

CREATE TABLE tags (
    tag_id bigint PRIMARY KEY,
    tag_name varchar(96) NOT NULL UNIQUE,
    tag_description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tags (
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(160) NOT NULL,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT product_tags_tag_fk FOREIGN KEY (tag_id)
        REFERENCES tags (tag_id)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    invoice_number varchar(64) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    invoice_date date NOT NULL,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fk FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT invoices_due_date_valid CHECK (due_date >= invoice_date),
    CONSTRAINT invoices_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT invoices_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_valid CHECK (total_amount >= 0),
    CONSTRAINT invoices_paid_valid CHECK (
        amount_paid >= 0 AND amount_paid <= total_amount
    ),
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')
    )
);

CREATE TABLE invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(400) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    discount_rate numeric(8,5) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_items_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_items_product_fk FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT invoice_items_line_unique UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 100
    ),
    CONSTRAINT invoice_items_discount_rate_valid CHECK (
        discount_rate >= 0 AND discount_rate <= 100
    ),
    CONSTRAINT invoice_items_total_valid CHECK (
        line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0
    )
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    shipment_number varchar(64) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    carrier_name varchar(160),
    tracking_number varchar(160),
    shipping_address text NOT NULL,
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_customer_fk FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT shipments_cost_valid CHECK (shipping_cost >= 0),
    CONSTRAINT shipments_status_valid CHECK (
        shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')
    ),
    CONSTRAINT shipments_delivery_sequence CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(18,3) NOT NULL,
    package_reference varchar(120),
    picked_at timestamptz,
    packed_at timestamptz,
    CONSTRAINT shipment_items_shipment_fk FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id),
    CONSTRAINT shipment_items_product_fk FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT shipment_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT shipment_items_pack_sequence CHECK (
        packed_at IS NULL OR picked_at IS NULL OR packed_at >= picked_at
    )
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    request_identifier varchar(160),
    event_payload json,
    source_ip_address varchar(64),
    success boolean NOT NULL DEFAULT true,
    failure_reason text
);

CREATE INDEX products_department_idx
    ON products (department_id);

CREATE INDEX products_active_name_idx
    ON products (discontinued, product_name);

CREATE INDEX customers_status_idx
    ON customers (account_status);

CREATE INDEX customers_email_idx
    ON customers (lower(email_address));

CREATE INDEX invoices_customer_date_idx
    ON invoices (customer_id, invoice_date DESC);

CREATE INDEX invoices_status_due_date_idx
    ON invoices (invoice_status, due_date);

CREATE INDEX invoice_items_product_idx
    ON invoice_items (product_id);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status);

CREATE INDEX shipments_tracking_idx
    ON shipments (tracking_number);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_time DESC);

CREATE INDEX audit_events_actor_time_idx
    ON audit_events (actor_name, event_time DESC);

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON tags FROM PUBLIC;
REVOKE ALL ON product_tags FROM PUBLIC;
REVOKE ALL ON invoices FROM PUBLIC;
REVOKE ALL ON invoice_items FROM PUBLIC;
REVOKE ALL ON shipments FROM PUBLIC;
REVOKE ALL ON shipment_items FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON departments, customers, products, tags, product_tags,
       invoices, invoice_items, shipments, shipment_items
    TO application_user;

GRANT SELECT, INSERT
    ON audit_events
    TO application_user;

GRANT SELECT
    ON departments, customers, products, tags, product_tags,
       invoices, invoice_items, shipments, shipment_items, audit_events
    TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON departments, customers, products, tags, product_tags,
       invoices, invoice_items, shipments, shipment_items, audit_events
    TO migration_owner;

GRANT USAGE
    ON SCHEMA public
    TO application_user, reporting_user, migration_owner;

GRANT application_user TO migration_owner;

REVOKE INSERT, UPDATE, DELETE
    ON departments, customers, products, tags, product_tags,
       invoices, invoice_items, shipments, shipment_items
    FROM reporting_user;

REVOKE UPDATE, DELETE
    ON audit_events
    FROM reporting_user;