DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;

CREATE ROLE migration_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO migration_admin;
GRANT app_writer TO migration_writer;
GRANT app_reader TO migration_reader;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    loyalty_points integer NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customers_loyalty_points_valid CHECK (loyalty_points >= 0),
    CONSTRAINT customers_account_status_valid CHECK (account_status IN ('active', 'inactive', 'suspended', 'closed')),
    CONSTRAINT customers_currency_valid CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_email_valid CHECK (position('@' IN email) > 1)
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_label varchar(40) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT customer_addresses_country_valid CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_addresses_label_valid CHECK (length(trim(address_label)) > 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    launched_at timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_quantity_valid CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_threshold_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT products_lifecycle_valid CHECK (
        discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at
    )
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    invoice_number varchar(40) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    discount_total numeric(14,2) NOT NULL DEFAULT 0,
    grand_total numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT,
    CONSTRAINT invoices_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_addresses (address_id) ON DELETE SET NULL,
    CONSTRAINT invoices_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT invoices_tax_total_valid CHECK (tax_total >= 0),
    CONSTRAINT invoices_discount_total_valid CHECK (discount_total >= 0),
    CONSTRAINT invoices_grand_total_valid CHECK (grand_total >= 0),
    CONSTRAINT invoices_due_date_valid CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at),
    CONSTRAINT invoices_paid_date_valid CHECK (paid_at IS NULL OR issued_at IS NULL OR paid_at >= issued_at)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    product_description varchar(240) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id) ON DELETE CASCADE,
    CONSTRAINT invoice_lines_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT,
    CONSTRAINT invoice_lines_invoice_number_unique UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_line_number_valid CHECK (line_number > 0),
    CONSTRAINT invoice_lines_quantity_valid CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoice_lines_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoice_lines_total_valid CHECK (line_total >= 0)
);

CREATE TABLE product_reviews (
    review_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(180),
    review_body text,
    is_verified_purchase boolean NOT NULL DEFAULT false,
    is_published boolean NOT NULL DEFAULT false,
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT product_reviews_product_customer_unique UNIQUE (product_id, customer_id),
    CONSTRAINT product_reviews_rating_valid CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_publication_valid CHECK (
        is_published = false OR published_at IS NOT NULL
    )
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT now(),
    actor_role varchar(128) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    request_identifier varchar(120),
    source_ip varchar(64),
    event_description text NOT NULL,
    previous_status varchar(40),
    resulting_status varchar(40),
    severity varchar(16) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_events_severity_valid CHECK (severity IN ('debug', 'info', 'notice', 'warning', 'error', 'critical')),
    CONSTRAINT audit_events_event_type_valid CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_name_valid CHECK (length(trim(entity_name)) > 0)
);

CREATE INDEX customers_last_name_idx
    ON customers (last_name, first_name);

CREATE INDEX customers_active_marketing_idx
    ON customers (marketing_consent, account_status, created_at);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, is_primary);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active, product_name);

CREATE INDEX products_reorder_idx
    ON products (available_quantity, reorder_threshold)
    WHERE is_active = true;

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, issued_at);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_at, invoice_status)
    WHERE invoice_status IN ('issued', 'partially_paid', 'overdue');

CREATE INDEX invoice_lines_product_idx
    ON invoice_lines (product_id, created_at);

CREATE INDEX product_reviews_product_publication_idx
    ON product_reviews (product_id, is_published, rating);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_id, event_time);

CREATE INDEX audit_events_actor_time_idx
    ON audit_events (actor_role, event_time);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE customers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_admin;
GRANT ALL PRIVILEGES ON TABLE invoice_lines TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product_reviews TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_lines TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_reviews TO app_writer;
GRANT INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_addresses TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_lines TO app_reader;
GRANT SELECT ON TABLE product_reviews TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

REVOKE DELETE ON TABLE customers FROM app_writer;
REVOKE DELETE ON TABLE customer_addresses FROM app_writer;
REVOKE DELETE ON TABLE products FROM app_writer;
REVOKE DELETE ON TABLE invoices FROM app_writer;
REVOKE DELETE ON TABLE invoice_lines FROM app_writer;
REVOKE DELETE ON TABLE product_reviews FROM app_writer;
REVOKE UPDATE, DELETE ON TABLE audit_events FROM app_writer;