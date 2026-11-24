DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS organizations;

DROP INDEX IF EXISTS idx_audit_events_entity;
DROP INDEX IF EXISTS idx_shipment_items_shipment;
DROP INDEX IF EXISTS idx_shipments_customer;
DROP INDEX IF EXISTS idx_invoice_lines_invoice;
DROP INDEX IF EXISTS idx_invoices_customer;
DROP INDEX IF EXISTS idx_product_reviews_product;
DROP INDEX IF EXISTS idx_order_items_order;
DROP INDEX IF EXISTS idx_orders_customer;
DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_warehouses_region;
DROP INDEX IF EXISTS idx_customers_email;
DROP INDEX IF EXISTS idx_organizations_name;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER app_reader
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300),
    tax_identifier VARCHAR(100),
    industry_code VARCHAR(50),
    contact_email VARCHAR(320) NOT NULL,
    contact_phone VARCHAR(40),
    headquarters_address TEXT,
    headquarters_city VARCHAR(120),
    headquarters_country CHAR(2) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_name_unique UNIQUE (organization_name),
    CONSTRAINT organizations_email_unique UNIQUE (contact_email),
    CONSTRAINT organizations_country_length CHECK (char_length(headquarters_country) = 2)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(150),
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone VARCHAR(40),
    date_of_birth DATE,
    preferred_language VARCHAR(20) NOT NULL DEFAULT 'en',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT customers_email_unique UNIQUE (organization_id, email),
    CONSTRAINT customers_external_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending'))
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    street_address TEXT NOT NULL,
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30),
    country_code CHAR(2) NOT NULL,
    capacity_units INTEGER NOT NULL DEFAULT 0,
    temperature_controlled BOOLEAN NOT NULL DEFAULT FALSE,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT warehouses_code_unique UNIQUE (organization_id, warehouse_code),
    CONSTRAINT warehouses_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_length CHECK (char_length(country_code) = 2)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    category_name VARCHAR(160),
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    weight_grams NUMERIC(12,3),
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT products_sku_unique UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_weight_nonnegative CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative CHECK (reorder_threshold >= 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    order_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_by_date DATE,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    billing_address TEXT,
    shipping_address TEXT,
    customer_note TEXT,
    internal_note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT orders_number_unique UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('draft', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'unfulfilled',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT order_items_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'allocated', 'packed', 'shipped', 'cancelled'))
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    rating SMALLINT NOT NULL,
    review_title VARCHAR(200),
    review_body TEXT,
    verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    published BOOLEAN NOT NULL DEFAULT FALSE,
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    moderated_at TIMESTAMPTZ,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT product_reviews_rating_valid CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_author_unique UNIQUE (product_id, customer_id)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_id BIGINT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(14,2) NOT NULL,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL,
    balance_due NUMERIC(14,2) NOT NULL,
    billing_details JSON,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT invoices_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT invoices_number_unique UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (subtotal >= 0 AND tax_amount >= 0 AND total_amount >= 0 AND balance_due >= 0)
);

CREATE TABLE invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT,
    line_description VARCHAR(500) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14,2) NOT NULL,
    line_tax NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_lines_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT invoice_lines_quantity_positive CHECK (quantity > 0),
    CONSTRAINT invoice_lines_prices_nonnegative
        CHECK (unit_price >= 0 AND tax_rate >= 0 AND line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    tracking_number VARCHAR(160),
    carrier_name VARCHAR(120),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'label_created',
    shipped_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    destination_address TEXT NOT NULL,
    package_count INTEGER NOT NULL DEFAULT 1,
    total_weight_grams NUMERIC(14,3),
    shipping_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT shipments_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT shipments_tracking_unique UNIQUE (tracking_number),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('label_created', 'in_transit', 'delivered', 'exception', 'cancelled')),
    CONSTRAINT shipments_package_count_positive CHECK (package_count > 0),
    CONSTRAINT shipments_weight_nonnegative
        CHECK (total_weight_grams IS NULL OR total_weight_grams >= 0)
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    packed_at TIMESTAMPTZ,
    packed_by VARCHAR(160),
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipments (shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_identifier VARCHAR(200) NOT NULL,
    event_type VARCHAR(120) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(200) NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier VARCHAR(200),
    source_ip_text VARCHAR(80),
    old_values JSON,
    new_values JSON,
    event_message TEXT,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
);

CREATE INDEX idx_organizations_name
    ON organizations (lower(organization_name));

CREATE INDEX idx_customers_email
    ON customers (lower(email));

CREATE INDEX idx_warehouses_region
    ON warehouses (organization_id, region, active);

CREATE INDEX idx_products_sku
    ON products (organization_id, sku);

CREATE INDEX idx_orders_customer
    ON orders (customer_id, order_date DESC);

CREATE INDEX idx_order_items_order
    ON order_items (order_id, product_id);

CREATE INDEX idx_product_reviews_product
    ON product_reviews (product_id, published, submitted_at DESC);

CREATE INDEX idx_invoices_customer
    ON invoices (customer_id, invoice_status, due_at);

CREATE INDEX idx_invoice_lines_invoice
    ON invoice_lines (invoice_id, product_id);

CREATE INDEX idx_shipments_customer
    ON shipments (customer_id, shipment_status, created_at DESC);

CREATE INDEX idx_shipment_items_shipment
    ON shipment_items (shipment_id, order_item_id);

CREATE INDEX idx_audit_events_entity
    ON audit_events (entity_type, entity_identifier, event_timestamp DESC);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT SELECT, INSERT, UPDATE ON organizations, customers, warehouses, products, orders, order_items, product_reviews, invoices, invoice_lines, shipments, shipment_items TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON organizations, customers, warehouses, products, orders, order_items, product_reviews, invoices, invoice_lines, shipments, shipment_items, audit_events TO app_reader;

GRANT SELECT ON organizations, customers, warehouses, products, orders, order_items, product_reviews, invoices, invoice_lines, shipments, shipment_items, audit_events TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_writer;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA public FROM app_reader;