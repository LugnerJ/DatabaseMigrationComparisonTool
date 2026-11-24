DROP VIEW IF EXISTS invoice_summary;
DROP VIEW IF EXISTS customer_activity;

DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS tenant_setting;
DROP TABLE IF EXISTS tenant;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_readonly;
DROP ROLE IF EXISTS application_readwrite;
DROP ROLE IF EXISTS application_owner;

CREATE ROLE application_owner NOLOGIN;
CREATE ROLE application_readwrite NOLOGIN;
CREATE ROLE application_readonly NOLOGIN;

CREATE USER application_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant (
    tenant_id bigint PRIMARY KEY,
    tenant_key text NOT NULL UNIQUE,
    tenant_name text NOT NULL,
    legal_name text NOT NULL,
    country_code varchar(2) NOT NULL,
    default_currency varchar(3) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT tenant_key_nonempty
        CHECK (length(btrim(tenant_key)) > 0),
    CONSTRAINT tenant_name_nonempty
        CHECK (length(btrim(tenant_name)) > 0),
    CONSTRAINT tenant_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT tenant_currency_valid
        CHECK (default_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE tenant_setting (
    tenant_id bigint NOT NULL,
    setting_key text NOT NULL,
    setting_value text,
    setting_type text NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    updated_by text NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    PRIMARY KEY (tenant_id, setting_key),
    CONSTRAINT tenant_setting_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT tenant_setting_type_valid
        CHECK (
            setting_type IN (
                'text',
                'integer',
                'numeric',
                'boolean',
                'date',
                'json'
            )
        ),
    CONSTRAINT tenant_setting_secret_name_valid
        CHECK (
            is_secret = false
            OR setting_key ~* '(password|secret|token|credential|private)'
        ),
    CONSTRAINT tenant_setting_value_required
        CHECK (
            setting_type = 'text'
            OR setting_value IS NOT NULL
        ),
    CONSTRAINT tenant_setting_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id)
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    external_reference text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL,
    phone text,
    date_of_birth date,
    status text NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    last_seen_at timestamptz,
    CONSTRAINT customer_external_reference_unique
        UNIQUE (tenant_id, external_reference),
    CONSTRAINT customer_email_unique
        UNIQUE (tenant_id, email),
    CONSTRAINT customer_status_valid
        CHECK (
            status IN (
                'active',
                'inactive',
                'blocked',
                'prospect'
            )
        ),
    CONSTRAINT customer_name_valid
        CHECK (
            length(btrim(first_name)) > 0
            AND length(btrim(last_name)) > 0
        ),
    CONSTRAINT customer_email_valid
        CHECK (
            email ~* '^[A-Z0-9.!#$%&''*+/=?^_`{|}~-]+@[A-Z0-9]([A-Z0-9-]{0,61}[A-Z0-9])?(\.[A-Z0-9]([A-Z0-9-]{0,61}[A-Z0-9])?)+$'
        ),
    CONSTRAINT customer_dates_valid
        CHECK (
            last_seen_at IS NULL
            OR last_seen_at >= registered_at
        ),
    CONSTRAINT customer_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type text NOT NULL,
    address_line_1 text NOT NULL,
    address_line_2 text,
    city text NOT NULL,
    region text,
    postal_code text NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customer_address_type_valid
        CHECK (
            address_type IN (
                'billing',
                'shipping',
                'residential',
                'business'
            )
        ),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_line_valid
        CHECK (
            length(btrim(address_line_1)) > 0
            AND length(btrim(city)) > 0
            AND length(btrim(postal_code)) > 0
        ),
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    sku text NOT NULL,
    product_name text NOT NULL,
    description text,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT product_sku_unique
        UNIQUE (tenant_id, sku),
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_metadata_object
        CHECK (
            metadata IS NULL
            OR json_typeof(metadata) = 'object'
        ),
    CONSTRAINT product_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number text NOT NULL,
    invoice_status text NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL,
    due_date date NOT NULL,
    currency_code varchar(3) NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT invoice_number_unique
        UNIQUE (tenant_id, invoice_number),
    CONSTRAINT invoice_status_valid
        CHECK (
            invoice_status IN (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void',
                'overdue'
            )
        ),
    CONSTRAINT invoice_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_dates_valid
        CHECK (due_date >= issue_date),
    CONSTRAINT invoice_amounts_valid
        CHECK (
            subtotal >= 0
            AND tax_total >= 0
            AND discount_total >= 0
            AND grand_total = subtotal + tax_total - discount_total
            AND grand_total >= 0
        ),
    CONSTRAINT invoice_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id),
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description text NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_totals_valid
        CHECK (
            line_subtotal = round(quantity * unit_price, 2)
            AND line_tax = round(
                (line_subtotal - discount_amount) * tax_rate / 100,
                2
            )
            AND line_total = line_subtotal - discount_amount + line_tax
            AND line_total >= 0
        ),
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    payment_reference text NOT NULL,
    payment_method text NOT NULL,
    payment_status text NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL,
    provider_name text,
    provider_transaction_id text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT payment_reference_unique
        UNIQUE (tenant_id, payment_reference),
    CONSTRAINT payment_method_valid
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'cash',
                'credit_note',
                'direct_debit'
            )
        ),
    CONSTRAINT payment_status_valid
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'settled',
                'failed',
                'refunded',
                'cancelled'
            )
        ),
    CONSTRAINT payment_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_processed_date_valid
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'failed',
                'cancelled'
            )
            OR processed_at IS NOT NULL
        ),
    CONSTRAINT payment_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id),
    CONSTRAINT payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    tenant_id bigint,
    actor_name text NOT NULL,
    event_type text NOT NULL,
    entity_name text NOT NULL,
    entity_id text,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT audit_event_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_entity_nonempty
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_event_payload_object
        CHECK (
            event_payload IS NULL
            OR json_typeof(event_payload) = 'object'
        ),
    CONSTRAINT audit_event_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenant (tenant_id)
);

CREATE INDEX customer_tenant_status_idx
    ON customer (tenant_id, status, registered_at DESC);

CREATE INDEX customer_email_lower_idx
    ON customer (tenant_id, lower(email));

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_primary DESC);

CREATE INDEX product_active_name_idx
    ON product (tenant_id, active, product_name);

CREATE INDEX invoice_customer_date_idx
    ON invoice (tenant_id, customer_id, issue_date DESC);

CREATE INDEX invoice_status_due_date_idx
    ON invoice (tenant_id, invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX payment_invoice_status_idx
    ON payment_transaction (invoice_id, payment_status, created_at DESC);

CREATE INDEX audit_event_tenant_time_idx
    ON audit_event (tenant_id, occurred_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_id);

REVOKE ALL ON TABLE tenant FROM PUBLIC;
REVOKE ALL ON TABLE tenant_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_owner;
GRANT USAGE ON SCHEMA public TO application_readwrite;
GRANT USAGE ON SCHEMA public TO application_readonly;

GRANT ALL PRIVILEGES ON TABLE tenant TO application_owner;
GRANT ALL PRIVILEGES ON TABLE tenant_setting TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer_address TO application_owner;
GRANT ALL PRIVILEGES ON TABLE product TO application_owner;
GRANT ALL PRIVILEGES ON TABLE invoice TO application_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_line TO application_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO application_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO application_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE tenant
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE tenant_setting
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE customer
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE customer_address
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE product
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE invoice
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE invoice_line
    TO application_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE payment_transaction
    TO application_readwrite;

GRANT SELECT, INSERT
    ON TABLE audit_event
    TO application_readwrite;

GRANT SELECT ON TABLE tenant TO application_readonly;
GRANT SELECT ON TABLE tenant_setting TO application_readonly;
GRANT SELECT ON TABLE customer TO application_readonly;
GRANT SELECT ON TABLE customer_address TO application_readonly;
GRANT SELECT ON TABLE product TO application_readonly;
GRANT SELECT ON TABLE invoice TO application_readonly;
GRANT SELECT ON TABLE invoice_line TO application_readonly;
GRANT SELECT ON TABLE payment_transaction TO application_readonly;
GRANT SELECT ON TABLE audit_event TO application_readonly;

GRANT application_owner TO application_user;
GRANT application_readwrite TO application_user;
GRANT application_readonly TO reporting_user;

GRANT SELECT
    ON TABLE tenant,
               tenant_setting,
               customer,
               customer_address,
               product,
               invoice,
               invoice_line,
               payment_transaction,
               audit_event
    TO reporting_user;