DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS inventory_adjustments;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS currencies;
DROP TABLE IF EXISTS tax_rates;
DROP TABLE IF EXISTS application_settings;

DROP USER IF EXISTS commerce_reader;
DROP USER IF EXISTS commerce_writer;
DROP USER IF EXISTS commerce_auditor;

CREATE USER commerce_reader
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER commerce_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER commerce_auditor
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE application_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE currencies (
    currency_id bigserial PRIMARY KEY,
    currency_code char(3) NOT NULL UNIQUE,
    currency_name varchar(100) NOT NULL,
    decimal_places smallint NOT NULL DEFAULT 2,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tax_rates (
    tax_rate_id bigserial PRIMARY KEY,
    tax_name varchar(120) NOT NULL,
    tax_code varchar(40) NOT NULL UNIQUE,
    percentage numeric(8,5) NOT NULL,
    country_code char(2) NOT NULL,
    region_code varchar(30),
    is_active boolean NOT NULL DEFAULT true,
    effective_from date NOT NULL,
    effective_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id bigserial PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    contact_name varchar(160),
    email varchar(320),
    phone varchar(40),
    currency_id bigint NOT NULL REFERENCES currencies(currency_id),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    manager_name varchar(160),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(50) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    preferred_currency_id bigint REFERENCES currencies(currency_id),
    tax_identifier varchar(100),
    is_active boolean NOT NULL DEFAULT true,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    address_type varchar(20) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES categories(category_id),
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    supplier_id bigint NOT NULL REFERENCES suppliers(supplier_id),
    category_id bigint NOT NULL REFERENCES categories(category_id),
    product_sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    currency_id bigint NOT NULL REFERENCES currencies(currency_id),
    tax_rate_id bigint REFERENCES tax_rates(tax_rate_id),
    weight_grams integer,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products(product_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    quantity_on_hand numeric(18,4) NOT NULL DEFAULT 0,
    quantity_reserved numeric(18,4) NOT NULL DEFAULT 0,
    reorder_level numeric(18,4) NOT NULL DEFAULT 0,
    reorder_quantity numeric(18,4) NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, warehouse_id)
);

CREATE TABLE inventory_adjustments (
    adjustment_id bigserial PRIMARY KEY,
    inventory_id bigint NOT NULL REFERENCES inventory(inventory_id),
    adjustment_quantity numeric(18,4) NOT NULL,
    adjustment_reason varchar(240) NOT NULL,
    reference_number varchar(100),
    performed_by varchar(160) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    billing_address_id bigint REFERENCES customer_addresses(address_id),
    shipping_address_id bigint REFERENCES customer_addresses(address_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    currency_id bigint NOT NULL REFERENCES currencies(currency_id),
    subtotal numeric(18,4) NOT NULL DEFAULT 0,
    tax_total numeric(18,4) NOT NULL DEFAULT 0,
    shipping_total numeric(18,4) NOT NULL DEFAULT 0,
    discount_total numeric(18,4) NOT NULL DEFAULT 0,
    grand_total numeric(18,4) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses(warehouse_id),
    shipment_number varchar(80) NOT NULL UNIQUE,
    carrier_name varchar(120),
    tracking_number varchar(160),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_items(order_item_id),
    quantity_shipped numeric(18,4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(100) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(18,4) NOT NULL,
    currency_id bigint NOT NULL REFERENCES currencies(currency_id),
    provider_response text,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(80) NOT NULL,
    actor_name varchar(160) NOT NULL,
    change_summary text NOT NULL,
    request_identifier varchar(160),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_last_name
    ON customers (last_name, first_name);

CREATE INDEX idx_products_category_active
    ON products (category_id, is_active);

CREATE INDEX idx_inventory_warehouse_product
    ON inventory (warehouse_id, product_id);

CREATE INDEX idx_orders_customer_created
    ON orders (customer_id, created_at DESC);

CREATE INDEX idx_orders_status_created
    ON orders (order_status, created_at DESC);

CREATE INDEX idx_order_items_product
    ON order_items (product_id);

CREATE INDEX idx_shipments_order_status
    ON shipments (order_id, shipment_status);

CREATE INDEX idx_payment_transactions_order
    ON payment_transactions (order_id, processed_at DESC);

CREATE INDEX idx_audit_log_entity
    ON audit_log (entity_name, entity_identifier, created_at DESC);

REVOKE ALL ON TABLE application_settings FROM PUBLIC;
REVOKE ALL ON TABLE currencies FROM PUBLIC;
REVOKE ALL ON TABLE tax_rates FROM PUBLIC;
REVOKE ALL ON TABLE suppliers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE inventory_adjustments FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO commerce_reader;
GRANT USAGE ON SCHEMA public TO commerce_writer;
GRANT USAGE ON SCHEMA public TO commerce_auditor;

GRANT SELECT ON TABLE
    currencies,
    tax_rates,
    suppliers,
    warehouses,
    customers,
    customer_addresses,
    categories,
    products,
    inventory,
    inventory_adjustments,
    orders,
    order_items,
    shipments,
    shipment_items,
    payment_transactions
TO commerce_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE
    customers,
    customer_addresses,
    orders,
    order_items,
    shipments,
    shipment_items,
    payment_transactions
TO commerce_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    products,
    inventory,
    inventory_adjustments
TO commerce_writer;

GRANT SELECT ON TABLE
    application_settings,
    currencies,
    tax_rates,
    suppliers,
    warehouses,
    customers,
    customer_addresses,
    categories,
    products,
    inventory,
    inventory_adjustments,
    orders,
    order_items,
    shipments,
    shipment_items,
    payment_transactions,
    audit_log
TO commerce_auditor;

GRANT INSERT ON TABLE audit_log TO commerce_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_auditor;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON TABLE audit_log
FROM commerce_reader;

REVOKE UPDATE, DELETE, TRUNCATE
ON TABLE payment_transactions
FROM commerce_reader;

REVOKE DELETE, TRUNCATE
ON TABLE customers, orders, order_items, shipments
FROM commerce_writer;