DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS purchase_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer;

CREATE USER app_owner
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE USER app_writer
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE USER app_reader
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE TABLE customer
(
    customer_id bigint PRIMARY KEY,
    external_reference text NOT NULL UNIQUE,
    legal_name text NOT NULL,
    contact_email text NOT NULL,
    contact_phone text,
    billing_address text NOT NULL,
    shipping_address text,
    customer_status text NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_exempt boolean NOT NULL DEFAULT false,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid
        CHECK (customer_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_email_nonempty
        CHECK (length(trim(contact_email)) > 3)
);

CREATE TABLE warehouse
(
    warehouse_id bigint PRIMARY KEY,
    warehouse_code text NOT NULL UNIQUE,
    warehouse_name text NOT NULL,
    address_line_one text NOT NULL,
    address_line_two text,
    city text NOT NULL,
    region text NOT NULL,
    postal_code text NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    available_units bigint NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_valid
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_available_valid
        CHECK (available_units >= 0),
    CONSTRAINT warehouse_inventory_consistent
        CHECK (available_units <= capacity_units),
    CONSTRAINT warehouse_country_valid
        CHECK (length(country_code) = 2)
);

CREATE TABLE product
(
    product_id bigint PRIMARY KEY,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    unit_of_measure text NOT NULL DEFAULT 'unit',
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    reorder_level bigint NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT product_reorder_level_valid
        CHECK (reorder_level >= 0),
    CONSTRAINT product_name_nonempty
        CHECK (length(trim(product_name)) > 0)
);

CREATE TABLE purchase_order
(
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number text NOT NULL UNIQUE,
    order_status text NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_by timestamptz,
    submitted_at timestamptz,
    approved_at timestamptz,
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_by text NOT NULL,
    CONSTRAINT purchase_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT purchase_order_status_valid
        CHECK (order_status IN ('draft', 'submitted', 'approved', 'fulfilled', 'cancelled')),
    CONSTRAINT purchase_order_currency_valid
        CHECK (length(currency_code) = 3),
    CONSTRAINT purchase_order_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT purchase_order_discount_valid
        CHECK (discount_total >= 0),
    CONSTRAINT purchase_order_tax_valid
        CHECK (tax_total >= 0),
    CONSTRAINT purchase_order_shipping_valid
        CHECK (shipping_total >= 0),
    CONSTRAINT purchase_order_total_valid
        CHECK (grand_total = subtotal - discount_total + tax_total + shipping_total)
);

CREATE TABLE order_item
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    requested_delivery_date date,
    fulfillment_status text NOT NULL DEFAULT 'pending',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES purchase_order(order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT order_item_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_item_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_valid
        CHECK (line_total = quantity * unit_price - discount_amount + tax_amount),
    CONSTRAINT order_item_status_valid
        CHECK (fulfillment_status IN ('pending', 'allocated', 'shipped', 'cancelled'))
);

CREATE TABLE invoice
(
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_id bigint UNIQUE,
    invoice_number text NOT NULL UNIQUE,
    invoice_status text NOT NULL DEFAULT 'issued',
    issued_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at timestamptz NOT NULL,
    paid_at timestamptz,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0.00,
    billing_notes text,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT invoice_order_fk
        FOREIGN KEY (order_id) REFERENCES purchase_order(order_id),
    CONSTRAINT invoice_status_valid
        CHECK (invoice_status IN ('issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_currency_valid
        CHECK (length(currency_code) = 3),
    CONSTRAINT invoice_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_valid
        CHECK (tax_total >= 0),
    CONSTRAINT invoice_total_valid
        CHECK (total_amount = subtotal + tax_total),
    CONSTRAINT invoice_amount_paid_valid
        CHECK (amount_paid >= 0 AND amount_paid <= total_amount),
    CONSTRAINT invoice_due_date_valid
        CHECK (due_at >= issued_at)
);

CREATE TABLE invoice_line
(
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    description text NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(14,2) NOT NULL,
    line_tax numeric(14,2) NOT NULL,
    line_total numeric(14,2) NOT NULL,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT invoice_line_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0),
    CONSTRAINT invoice_line_subtotal_valid
        CHECK (line_subtotal = quantity * unit_price),
    CONSTRAINT invoice_line_tax_valid
        CHECK (line_tax = round(line_subtotal * tax_rate / 100, 2)),
    CONSTRAINT invoice_line_total_valid
        CHECK (line_total = line_subtotal + line_tax)
);

CREATE TABLE shipment
(
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number text UNIQUE,
    carrier_name text,
    shipment_status text NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_address text NOT NULL,
    package_count integer NOT NULL DEFAULT 1,
    total_weight numeric(12,3),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES purchase_order(order_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipment_package_count_valid
        CHECK (package_count > 0),
    CONSTRAINT shipment_weight_valid
        CHECK (total_weight IS NULL OR total_weight >= 0),
    CONSTRAINT shipment_delivery_sequence_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at)
);

CREATE TABLE shipment_item
(
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity numeric(14,3) NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id),
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_item(order_item_id),
    CONSTRAINT shipment_item_unique
        UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_packing_sequence_valid
        CHECK (packed_at IS NULL OR picked_at IS NOT NULL AND packed_at >= picked_at)
);

CREATE TABLE audit_event
(
    audit_event_id bigint PRIMARY KEY,
    entity_name text NOT NULL,
    entity_id bigint NOT NULL,
    action_name text NOT NULL,
    actor_name text NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    previous_values json,
    new_values json,
    request_identifier text,
    CONSTRAINT audit_event_entity_name_valid
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_event_action_valid
        CHECK (action_name IN ('insert', 'update', 'delete', 'approve', 'cancel', 'ship', 'pay'))
);

CREATE INDEX customer_status_idx
    ON customer (customer_status);

CREATE INDEX product_active_name_idx
    ON product (is_active, product_name);

CREATE INDEX purchase_order_customer_status_idx
    ON purchase_order (customer_id, order_status, ordered_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status, due_at);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_id, event_timestamp);

REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE purchase_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT SELECT ON TABLE customer TO app_reader;
GRANT SELECT ON TABLE warehouse TO app_reader;
GRANT SELECT ON TABLE product TO app_reader;
GRANT SELECT ON TABLE purchase_order TO app_reader;
GRANT SELECT ON TABLE order_item TO app_reader;
GRANT SELECT ON TABLE invoice TO app_reader;
GRANT SELECT ON TABLE invoice_line TO app_reader;
GRANT SELECT ON TABLE shipment TO app_reader;
GRANT SELECT ON TABLE shipment_item TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE purchase_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_line TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_item TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_event TO app_writer;

GRANT ALL PRIVILEGES ON TABLE customer TO app_owner;
GRANT ALL PRIVILEGES ON TABLE warehouse TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product TO app_owner;
GRANT ALL PRIVILEGES ON TABLE purchase_order TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_item TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_line TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_item TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO app_owner;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE, CREATE ON SCHEMA public TO app_owner;