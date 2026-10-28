DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_lines;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS currencies;

DROP ROLE IF EXISTS customer_api;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE customer_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE currencies (
    currency_id BIGSERIAL PRIMARY KEY,
    currency_code VARCHAR(3) NOT NULL UNIQUE,
    currency_name VARCHAR(120) NOT NULL,
    decimal_places SMALLINT NOT NULL DEFAULT 2,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    trading_name VARCHAR(240),
    email_address VARCHAR(320) NOT NULL UNIQUE,
    telephone_number VARCHAR(40),
    billing_address_line_1 VARCHAR(240) NOT NULL,
    billing_address_line_2 VARCHAR(240),
    billing_city VARCHAR(120) NOT NULL,
    billing_region VARCHAR(120),
    billing_postal_code VARCHAR(30) NOT NULL,
    billing_country_code VARCHAR(2) NOT NULL,
    preferred_currency_id BIGINT NOT NULL REFERENCES currencies(currency_id),
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(40) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code VARCHAR(2) NOT NULL,
    manager_name VARCHAR(180),
    contact_email VARCHAR(320),
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    opened_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(120) NOT NULL,
    manufacturer_name VARCHAR(180),
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'unit',
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18,4) NOT NULL DEFAULT 0,
    reorder_quantity NUMERIC(18,4) NOT NULL DEFAULT 0,
    is_serialized BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_currency_id BIGINT NOT NULL REFERENCES currencies(currency_id),
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    sales_channel VARCHAR(80) NOT NULL DEFAULT 'direct',
    customer_reference VARCHAR(120),
    shipping_address_line_1 VARCHAR(240) NOT NULL,
    shipping_address_line_2 VARCHAR(240),
    shipping_city VARCHAR(120) NOT NULL,
    shipping_region VARCHAR(120),
    shipping_postal_code VARCHAR(30) NOT NULL,
    shipping_country_code VARCHAR(2) NOT NULL,
    requested_delivery_date DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_lines (
    order_line_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    requested_warehouse_id BIGINT REFERENCES warehouses(warehouse_id),
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'unfulfilled',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, line_number)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    shipment_number VARCHAR(60) NOT NULL UNIQUE,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id),
    carrier_name VARCHAR(120),
    service_level VARCHAR(100),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'prepared',
    shipping_address_line_1 VARCHAR(240) NOT NULL,
    shipping_address_line_2 VARCHAR(240),
    shipping_city VARCHAR(120) NOT NULL,
    shipping_region VARCHAR(120),
    shipping_postal_code VARCHAR(30) NOT NULL,
    shipping_country_code VARCHAR(2) NOT NULL,
    packaged_at TIMESTAMPTZ,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    event_code VARCHAR(60) NOT NULL,
    event_description TEXT NOT NULL,
    event_city VARCHAR(120),
    event_region VARCHAR(120),
    event_country_code VARCHAR(2),
    event_occurred_at TIMESTAMPTZ NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_system VARCHAR(100) NOT NULL DEFAULT 'internal',
    external_event_reference VARCHAR(160),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    invoice_currency_id BIGINT NOT NULL REFERENCES currencies(currency_id),
    invoice_status VARCHAR(40) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id),
    order_line_id BIGINT REFERENCES order_lines(order_line_id),
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE INDEX idx_customers_currency_id
    ON customers (preferred_currency_id);

CREATE INDEX idx_customers_active_email
    ON customers (is_active, email_address);

CREATE INDEX idx_products_category_active
    ON products (product_category, is_active);

CREATE INDEX idx_orders_customer_created
    ON orders (customer_id, created_at DESC);

CREATE INDEX idx_orders_status_created
    ON orders (order_status, created_at DESC);

CREATE INDEX idx_order_lines_product
    ON order_lines (product_id);

CREATE INDEX idx_order_lines_warehouse_status
    ON order_lines (requested_warehouse_id, fulfillment_status);

CREATE INDEX idx_shipments_order
    ON shipments (order_id);

CREATE INDEX idx_shipments_status
    ON shipments (shipment_status);

CREATE INDEX idx_shipment_events_shipment_time
    ON shipment_events (shipment_id, event_occurred_at DESC);

CREATE INDEX idx_invoices_customer_issue_date
    ON invoices (customer_id, issue_date DESC);

CREATE INDEX idx_invoices_status_due_date
    ON invoices (invoice_status, due_date);

CREATE INDEX idx_invoice_lines_invoice
    ON invoice_lines (invoice_id);

REVOKE ALL PRIVILEGES ON TABLE currencies FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_lines FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice_lines FROM PUBLIC;

GRANT SELECT ON TABLE currencies TO app_readonly;
GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE warehouses TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE orders TO app_readonly;
GRANT SELECT ON TABLE order_lines TO app_readonly;
GRANT SELECT ON TABLE shipments TO app_readonly;
GRANT SELECT ON TABLE shipment_events TO app_readonly;
GRANT SELECT ON TABLE invoices TO app_readonly;
GRANT SELECT ON TABLE invoice_lines TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE currencies TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_lines TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_events TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_lines TO app_writer;

GRANT SELECT ON TABLE currencies TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE warehouses TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_lines TO reporting_user;
GRANT SELECT ON TABLE shipments TO reporting_user;
GRANT SELECT ON TABLE shipment_events TO reporting_user;
GRANT SELECT ON TABLE invoices TO reporting_user;
GRANT SELECT ON TABLE invoice_lines TO reporting_user;

GRANT SELECT ON TABLE currencies TO customer_api;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO customer_api;
GRANT SELECT ON TABLE warehouses TO customer_api;
GRANT SELECT ON TABLE products TO customer_api;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO customer_api;
GRANT SELECT, INSERT, UPDATE ON TABLE order_lines TO customer_api;
GRANT SELECT ON TABLE shipments TO customer_api;
GRANT SELECT ON TABLE shipment_events TO customer_api;
GRANT SELECT ON TABLE invoices TO customer_api;
GRANT SELECT ON TABLE invoice_lines TO customer_api;

GRANT USAGE, SELECT ON SEQUENCE currencies_currency_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_lines_order_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_events_shipment_event_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_invoice_line_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO customer_api;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO customer_api;
GRANT USAGE, SELECT ON SEQUENCE order_lines_order_line_id_seq TO customer_api;