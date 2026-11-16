DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS accounts;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    account_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    account_tier VARCHAR(30) NOT NULL DEFAULT 'standard',
    credit_limit NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_code_format CHECK (
        length(account_code) BETWEEN 3 AND 40
        AND account_code = upper(account_code)
        AND account_code ~ '^[A-Z0-9_-]+$'
    ),
    CONSTRAINT accounts_email_format CHECK (
        position('@' IN email_address) > 1
        AND position('.' IN substring(email_address FROM position('@' IN email_address) + 2)) > 0
    ),
    CONSTRAINT accounts_tier_valid CHECK (
        account_tier IN ('standard', 'premium', 'enterprise', 'suspended')
    ),
    CONSTRAINT accounts_credit_limit_valid CHECK (
        credit_limit >= 0.00
        AND credit_limit <= 999999999999.99
    )
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    external_reference VARCHAR(80) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    preferred_language VARCHAR(12) NOT NULL DEFAULT 'en',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    risk_score NUMERIC(6, 3) NOT NULL DEFAULT 0.000,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_external_reference_unique UNIQUE (account_id, external_reference),
    CONSTRAINT customers_name_valid CHECK (
        length(trim(first_name)) >= 1
        AND length(trim(last_name)) >= 1
    ),
    CONSTRAINT customers_risk_score_valid CHECK (
        risk_score >= 0.000
        AND risk_score <= 100.000
    ),
    CONSTRAINT customers_birth_date_valid CHECK (
        birth_date IS NULL OR birth_date <= CURRENT_DATE
    )
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    available_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_unique UNIQUE (account_id, sku),
    CONSTRAINT products_price_valid CHECK (
        unit_price >= 0.00
        AND unit_price <= 999999999999.99
    ),
    CONSTRAINT products_tax_rate_valid CHECK (
        tax_rate >= 0.0000
        AND tax_rate <= 100.0000
    ),
    CONSTRAINT products_inventory_valid CHECK (
        reorder_threshold >= 0
        AND available_quantity >= 0
    ),
    CONSTRAINT products_name_valid CHECK (
        length(trim(product_name)) >= 2
        AND length(trim(category_name)) >= 2
    )
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(60) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    CONSTRAINT orders_status_valid CHECK (
        order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')
    ),
    CONSTRAINT orders_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT orders_amounts_valid CHECK (
        subtotal_amount >= 0.00
        AND discount_amount >= 0.00
        AND tax_amount >= 0.00
        AND shipping_amount >= 0.00
        AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT orders_fulfillment_valid CHECK (
        fulfilled_at IS NULL OR fulfilled_at >= placed_at
    )
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(14, 2) NOT NULL,
    line_tax NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT order_items_line_unique UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_valid CHECK (
        quantity > 0
        AND quantity <= 1000000
    ),
    CONSTRAINT order_items_price_valid CHECK (
        unit_price >= 0.00
        AND line_subtotal = round(quantity * unit_price, 2)
    ),
    CONSTRAINT order_items_discount_valid CHECK (
        discount_rate >= 0.0000
        AND discount_rate <= 100.0000
        AND line_tax >= 0.00
        AND line_total = round(line_subtotal - (line_subtotal * discount_rate / 100.0000) + line_tax, 2)
    )
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    amount_paid NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoices_dates_valid CHECK (
        due_at >= issued_at
    ),
    CONSTRAINT invoices_amounts_valid CHECK (
        subtotal_amount >= 0.00
        AND tax_amount >= 0.00
        AND total_amount = subtotal_amount + tax_amount
        AND amount_paid >= 0.00
        AND amount_paid <= total_amount
    )
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(100) NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14, 2) NOT NULL,
    transaction_fee NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    received_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    processor_name VARCHAR(100),
    CONSTRAINT payments_method_valid CHECK (
        payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'digital_wallet')
    ),
    CONSTRAINT payments_status_valid CHECK (
        payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')
    ),
    CONSTRAINT payments_amount_valid CHECK (
        amount > 0.00
        AND transaction_fee >= 0.00
        AND transaction_fee <= amount
    )
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(100) NOT NULL,
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'ready',
    shipping_address TEXT NOT NULL,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_date DATE,
    CONSTRAINT shipments_status_valid CHECK (
        shipment_status IN ('ready', 'label_created', 'in_transit', 'delivered', 'returned', 'lost')
    ),
    CONSTRAINT shipments_delivery_dates_valid CHECK (
        delivered_at IS NULL
        OR shipped_at IS NULL
        OR delivered_at >= shipped_at
    ),
    CONSTRAINT shipments_tracking_valid CHECK (
        tracking_number IS NULL OR length(trim(tracking_number)) >= 6
    )
);

CREATE TABLE inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    movement_type VARCHAR(30) NOT NULL,
    quantity_delta INTEGER NOT NULL,
    quantity_after INTEGER NOT NULL,
    reference_code VARCHAR(100),
    movement_reason TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_movement_type_valid CHECK (
        movement_type IN ('purchase', 'sale', 'return', 'adjustment', 'reservation', 'release')
    ),
    CONSTRAINT inventory_quantity_valid CHECK (
        quantity_after >= 0
        AND quantity_delta <> 0
    ),
    CONSTRAINT inventory_reason_valid CHECK (
        length(trim(movement_reason)) >= 3
    )
);

CREATE TABLE support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE SET NULL,
    ticket_number VARCHAR(60) NOT NULL UNIQUE,
    subject VARCHAR(240) NOT NULL,
    description TEXT NOT NULL,
    priority VARCHAR(20) NOT NULL DEFAULT 'normal',
    ticket_status VARCHAR(30) NOT NULL DEFAULT 'open',
    assigned_team VARCHAR(100),
    opened_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMPTZ,
    CONSTRAINT support_priority_valid CHECK (
        priority IN ('low', 'normal', 'high', 'urgent')
    ),
    CONSTRAINT support_status_valid CHECK (
        ticket_status IN ('open', 'in_progress', 'waiting', 'resolved', 'closed')
    ),
    CONSTRAINT support_subject_valid CHECK (
        length(trim(subject)) BETWEEN 3 AND 240
    ),
    CONSTRAINT support_resolution_valid CHECK (
        resolved_at IS NULL OR resolved_at >= opened_at
    )
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT REFERENCES accounts(account_id) ON DELETE SET NULL,
    event_category VARCHAR(60) NOT NULL,
    event_action VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(160),
    actor_name VARCHAR(160) NOT NULL,
    event_details TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_category_valid CHECK (
        length(trim(event_category)) BETWEEN 2 AND 60
    ),
    CONSTRAINT audit_action_valid CHECK (
        length(trim(event_action)) BETWEEN 2 AND 100
    ),
    CONSTRAINT audit_entity_valid CHECK (
        length(trim(entity_name)) BETWEEN 2 AND 100
    ),
    CONSTRAINT audit_actor_valid CHECK (
        length(trim(actor_name)) BETWEEN 2 AND 160
    )
);

CREATE INDEX accounts_active_tier_idx
    ON accounts (is_active, account_tier);

CREATE INDEX customers_account_name_idx
    ON customers (account_id, last_name, first_name);

CREATE INDEX products_account_category_idx
    ON products (account_id, category_name, is_discontinued);

CREATE INDEX products_available_quantity_idx
    ON products (account_id, available_quantity);

CREATE INDEX orders_account_status_created_idx
    ON orders (account_id, order_status, placed_at DESC);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, order_id);

CREATE INDEX invoices_account_status_due_idx
    ON invoices (account_id, invoice_status, due_at);

CREATE INDEX payments_invoice_received_idx
    ON payments (invoice_id, received_at DESC);

CREATE INDEX shipments_status_estimated_idx
    ON shipments (shipment_status, estimated_delivery_date);

CREATE INDEX inventory_product_created_idx
    ON inventory_movements (product_id, created_at DESC);

CREATE INDEX support_tickets_account_status_idx
    ON support_tickets (account_id, ticket_status, priority);

CREATE INDEX support_tickets_customer_idx
    ON support_tickets (customer_id, opened_at DESC);

CREATE INDEX audit_events_account_occurred_idx
    ON audit_events (account_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON accounts TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON payments TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON inventory_movements TO app_reader;
GRANT SELECT ON support_tickets TO app_reader;
GRANT SELECT ON audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON inventory_movements TO app_writer;
GRANT SELECT, INSERT, UPDATE ON support_tickets TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT ALL PRIVILEGES ON accounts TO app_owner;
GRANT ALL PRIVILEGES ON customers TO app_owner;
GRANT ALL PRIVILEGES ON products TO app_owner;
GRANT ALL PRIVILEGES ON orders TO app_owner;
GRANT ALL PRIVILEGES ON order_items TO app_owner;
GRANT ALL PRIVILEGES ON invoices TO app_owner;
GRANT ALL PRIVILEGES ON payments TO app_owner;
GRANT ALL PRIVILEGES ON shipments TO app_owner;
GRANT ALL PRIVILEGES ON inventory_movements TO app_owner;
GRANT ALL PRIVILEGES ON support_tickets TO app_owner;
GRANT ALL PRIVILEGES ON audit_events TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;

REVOKE DELETE ON accounts FROM app_writer;
REVOKE DELETE ON customers FROM app_writer;
REVOKE DELETE ON products FROM app_writer;
REVOKE DELETE ON orders FROM app_writer;
REVOKE DELETE ON order_items FROM app_writer;
REVOKE DELETE ON invoices FROM app_writer;
REVOKE DELETE ON payments FROM app_writer;
REVOKE DELETE ON shipments FROM app_writer;
REVOKE DELETE ON inventory_movements FROM app_writer;
REVOKE DELETE ON support_tickets FROM app_writer;
REVOKE DELETE ON audit_events FROM app_writer;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;