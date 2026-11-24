CREATE SCHEMA IF NOT EXISTS app;
DROP TABLE IF EXISTS app.audit_events;
DROP TABLE IF EXISTS app.invoice_items;
DROP TABLE IF EXISTS app.invoices;
DROP TABLE IF EXISTS app.product_categories;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.customer_addresses;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.organizations;
DROP SEQUENCE IF EXISTS app.audit_events_id_seq;
DROP SEQUENCE IF EXISTS app.invoice_items_id_seq;
DROP SEQUENCE IF EXISTS app.invoices_id_seq;
DROP SEQUENCE IF EXISTS app.product_categories_id_seq;
DROP SEQUENCE IF EXISTS app.products_id_seq;
DROP SEQUENCE IF EXISTS app.customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS app.customers_id_seq;
DROP SEQUENCE IF EXISTS app.organizations_id_seq;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;
CREATE ROLE app_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SEQUENCE app.organizations_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.customer_addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.product_categories_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.invoices_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.invoice_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE SEQUENCE app.audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;
CREATE TABLE app.organizations (
    organization_id bigint NOT NULL DEFAULT nextval('app.organizations_id_seq'),
    organization_code text NOT NULL,
    legal_name text NOT NULL,
    display_name text NOT NULL,
    tax_identifier text,
    contact_email text,
    contact_phone text,
    active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT organizations_pk PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_uq UNIQUE (organization_code),
    CONSTRAINT organizations_name_ck CHECK (length(btrim(legal_name)) >= 2),
    CONSTRAINT organizations_email_ck CHECK (contact_email IS NULL OR position('@' IN contact_email) > 1)
);
CREATE TABLE app.customers (
    customer_id bigint NOT NULL DEFAULT nextval('app.customers_id_seq'),
    organization_id bigint NOT NULL,
    customer_number text NOT NULL,
    first_name text NOT NULL,
    middle_name text,
    last_name text NOT NULL,
    email text,
    phone text,
    status text NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_seen_at timestamptz,
    CONSTRAINT customers_pk PRIMARY KEY (customer_id),
    CONSTRAINT customers_organization_fk FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customers_number_uq UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_status_ck CHECK (status IN ('active', 'inactive', 'blocked', 'pending')),
    CONSTRAINT customers_points_ck CHECK (loyalty_points >= 0),
    CONSTRAINT customers_name_ck CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0),
    CONSTRAINT customers_email_ck CHECK (email IS NULL OR position('@' IN email) > 1)
);
CREATE TABLE app.customer_addresses (
    address_id bigint NOT NULL DEFAULT nextval('app.customer_addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type text NOT NULL DEFAULT 'shipping',
    recipient_name text NOT NULL,
    address_line_1 text NOT NULL,
    address_line_2 text,
    city text NOT NULL,
    region text NOT NULL,
    postal_code text NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_pk PRIMARY KEY (address_id),
    CONSTRAINT customer_addresses_customer_fk FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_addresses_type_ck CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_ck CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_addresses_postal_ck CHECK (length(btrim(postal_code)) >= 3)
);
CREATE TABLE app.product_categories (
    category_id bigint NOT NULL DEFAULT nextval('app.product_categories_id_seq'),
    organization_id bigint NOT NULL,
    parent_category_id bigint,
    category_code text NOT NULL,
    category_name text NOT NULL,
    description text,
    sort_order integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_categories_pk PRIMARY KEY (category_id),
    CONSTRAINT product_categories_organization_fk FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_categories_parent_fk FOREIGN KEY (parent_category_id)
        REFERENCES app.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT product_categories_code_uq UNIQUE (organization_id, category_code),
    CONSTRAINT product_categories_sort_ck CHECK (sort_order >= 0),
    CONSTRAINT product_categories_name_ck CHECK (length(btrim(category_name)) >= 2)
);
CREATE TABLE app.products (
    product_id bigint NOT NULL DEFAULT nextval('app.products_id_seq'),
    organization_id bigint NOT NULL,
    category_id bigint,
    sku text NOT NULL,
    product_name text NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2),
    currency_code char(3) NOT NULL DEFAULT 'USD',
    quantity_on_hand numeric(14,3) NOT NULL DEFAULT 0,
    reorder_level numeric(14,3) NOT NULL DEFAULT 0,
    weight_kg numeric(12,4),
    active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_pk PRIMARY KEY (product_id),
    CONSTRAINT products_organization_fk FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT products_category_fk FOREIGN KEY (category_id)
        REFERENCES app.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT products_sku_uq UNIQUE (organization_id, sku),
    CONSTRAINT products_price_ck CHECK (unit_price >= 0 AND (cost_price IS NULL OR cost_price >= 0)),
    CONSTRAINT products_quantity_ck CHECK (quantity_on_hand >= 0 AND reorder_level >= 0),
    CONSTRAINT products_weight_ck CHECK (weight_kg IS NULL OR weight_kg >= 0),
    CONSTRAINT products_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$')
);
CREATE TABLE app.invoices (
    invoice_id bigint NOT NULL DEFAULT nextval('app.invoices_id_seq'),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number text NOT NULL,
    invoice_status text NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL DEFAULT CURRENT_DATE,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    billing_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    paid_at timestamptz,
    CONSTRAINT invoices_pk PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_organization_fk FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoices_customer_fk FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_uq UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_ck CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_dates_ck CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_ck CHECK (subtotal >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$')
);
CREATE TABLE app.invoice_items (
    invoice_item_id bigint NOT NULL DEFAULT nextval('app.invoice_items_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description text NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    product_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_items_pk PRIMARY KEY (invoice_item_id),
    CONSTRAINT invoice_items_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES app.invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_product_fk FOREIGN KEY (product_id)
        REFERENCES app.products (product_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT invoice_items_line_uq UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_line_ck CHECK (line_number > 0),
    CONSTRAINT invoice_items_values_ck CHECK (quantity > 0 AND unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0 AND line_total >= 0)
);
CREATE TABLE app.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('app.audit_events_id_seq'),
    organization_id bigint,
    actor_name text NOT NULL,
    event_type text NOT NULL,
    entity_name text NOT NULL,
    entity_id text,
    event_description text NOT NULL,
    previous_values jsonb NOT NULL DEFAULT '{}'::jsonb,
    new_values jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_identifier text,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_events_pk PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_organization_fk FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_events_type_ck CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_ck CHECK (length(btrim(entity_name)) > 0)
);
CREATE INDEX customers_organization_status_idx
    ON app.customers (organization_id, status, last_name, first_name);
CREATE INDEX customer_addresses_customer_type_idx
    ON app.customer_addresses (customer_id, address_type, is_primary);
CREATE INDEX product_categories_parent_idx
    ON app.product_categories (parent_category_id, sort_order);
CREATE INDEX products_category_active_idx
    ON app.products (category_id, active, product_name);
CREATE INDEX products_organization_price_idx
    ON app.products (organization_id, unit_price, active);
CREATE INDEX invoices_customer_date_idx
    ON app.invoices (customer_id, issue_date DESC, invoice_status);
CREATE INDEX invoices_status_due_date_idx
    ON app.invoices (invoice_status, due_date, organization_id);
CREATE INDEX invoice_items_invoice_idx
    ON app.invoice_items (invoice_id, line_number);
CREATE INDEX audit_events_entity_idx
    ON app.audit_events (entity_name, entity_id, occurred_at DESC);
CREATE INDEX audit_events_organization_time_idx
    ON app.audit_events (organization_id, occurred_at DESC);
GRANT USAGE ON SCHEMA app TO app_reader;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT USAGE ON SCHEMA app TO app_owner;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT SELECT, INSERT, UPDATE ON app.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.invoice_items TO app_writer;
GRANT SELECT, INSERT ON app.audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app TO app_owner;
GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app FROM PUBLIC;