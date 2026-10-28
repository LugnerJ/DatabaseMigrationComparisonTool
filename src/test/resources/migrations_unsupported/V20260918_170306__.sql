DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reader
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    billing_email varchar(320) NOT NULL,
    contact_phone varchar(40),
    headquarters_country char(2) NOT NULL,
    tax_identifier varchar(120),
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_length
        CHECK (char_length(organization_code) >= 3),
    CONSTRAINT organizations_name_length
        CHECK (char_length(legal_name) >= 2),
    CONSTRAINT organizations_country_format
        CHECK (headquarters_country ~ '^[A-Z]{2}$')
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(160) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    attributes json,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT customers_organization_reference_uk
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_email_format
        CHECK (position('@' in email) > 1),
    CONSTRAINT customers_status_value
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120),
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_available boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discontinued_at timestamp with time zone,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT products_organization_sku_uk
        UNIQUE (organization_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE product_reviews (
    review_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(240),
    review_body text,
    review_status varchar(24) NOT NULL DEFAULT 'published',
    verified_purchase boolean NOT NULL DEFAULT false,
    submitted_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    moderated_at timestamp with time zone,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE CASCADE,
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT product_reviews_customer_product_uk
        UNIQUE (customer_id, product_id),
    CONSTRAINT product_reviews_rating_range
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_status_value
        CHECK (review_status IN ('pending', 'published', 'rejected', 'archived'))
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(100) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    issued_at timestamp with time zone,
    due_at timestamp with time zone,
    paid_at timestamp with time zone,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_number_uk
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_value
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (total_amount >= 0)
);

CREATE TABLE invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    item_description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT invoice_items_line_uk
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE payments (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    payment_reference varchar(180) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processor_name varchar(100),
    processor_transaction_id varchar(200),
    received_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details json,
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT payments_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT payments_method_value
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'wallet', 'other')),
    CONSTRAINT payments_status_value
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded', 'cancelled')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    actor_username varchar(120) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(200),
    request_identifier varchar(200),
    event_payload json,
    client_ip_address varchar(64),
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_event_type_length
        CHECK (char_length(event_type) >= 3),
    CONSTRAINT audit_events_entity_name_length
        CHECK (char_length(entity_name) >= 1)
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, updated_at);

CREATE INDEX customers_organization_status_idx
    ON customers (organization_id, customer_status, last_seen_at);

CREATE INDEX customers_email_lower_idx
    ON customers (lower(email));

CREATE INDEX products_organization_category_idx
    ON products (organization_id, product_category, is_available);

CREATE INDEX products_available_inventory_idx
    ON products (is_available, inventory_quantity, reorder_threshold);

CREATE INDEX product_reviews_product_status_idx
    ON product_reviews (product_id, review_status, submitted_at);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, due_at);

CREATE INDEX invoices_organization_created_idx
    ON invoices (organization_id, created_at);

CREATE INDEX invoice_items_product_idx
    ON invoice_items (product_id, invoice_id);

CREATE INDEX payments_invoice_status_idx
    ON payments (invoice_id, payment_status, received_at);

CREATE INDEX payments_customer_created_idx
    ON payments (customer_id, created_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_name, entity_identifier, occurred_at);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_reviews TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_reviews TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE organizations TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_reviews TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_items TO app_reader;
GRANT SELECT ON TABLE payments TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;