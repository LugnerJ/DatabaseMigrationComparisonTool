DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_summary;
DROP FUNCTION IF EXISTS calculate_order_total(bigint);
DROP FUNCTION IF EXISTS customer_lifetime_value(bigint);
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS audit_events;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_analyst;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_analyst
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_loyalty_points_nonnegative
        CHECK (loyalty_points >= 0),
    CONSTRAINT customers_email_nonempty
        CHECK (length(trim(email)) > 3)
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(20) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    state_region VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    category_description TEXT,
    parent_category_id BIGINT REFERENCES product_categories(category_id),
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES product_categories(category_id),
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    cost_price NUMERIC(14, 2),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12, 3),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    launched_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_quantity_valid
        CHECK (quantity_in_stock >= 0),
    CONSTRAINT products_reorder_threshold_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams > 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    billing_address_id BIGINT REFERENCES addresses(address_id),
    shipping_address_id BIGINT REFERENCES addresses(address_id),
    order_number VARCHAR(40) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_subtotal_valid
        CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_valid
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_total_valid
        CHECK (total_amount >= 0),
    CONSTRAINT orders_dates_valid
        CHECK (fulfilled_at IS NULL OR placed_at IS NULL OR fulfilled_at >= placed_at)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(60) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    provider_response json,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('created', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount >= 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(100) NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    event_payload json,
    performed_by VARCHAR(200) NOT NULL DEFAULT CURRENT_USER,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_type_nonempty
        CHECK (length(trim(event_type)) > 0)
);

CREATE INDEX customers_last_name_idx
    ON customers (lower(last_name), lower(first_name));

CREATE INDEX customers_created_at_idx
    ON customers (created_at DESC);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX products_stock_reorder_idx
    ON products (quantity_in_stock, reorder_threshold)
    WHERE is_active = TRUE;

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payment_transactions_order_idx
    ON payment_transactions (order_id, created_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE FUNCTION calculate_order_total(input_order_id BIGINT)
RETURNS NUMERIC(14, 2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        (
            SELECT ROUND(
                COALESCE(SUM(
                    (oi.quantity::NUMERIC * oi.unit_price)
                    - oi.discount_amount
                ), 0)::NUMERIC,
                2
            )
            FROM order_items AS oi
            WHERE oi.order_id = input_order_id
        ),
        0
    )::NUMERIC(14, 2);
$function$;

CREATE FUNCTION customer_lifetime_value(input_customer_id BIGINT)
RETURNS NUMERIC(14, 2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        ROUND(
            SUM(
                CASE
                    WHEN o.order_status IN ('paid', 'processing', 'shipped', 'completed')
                    THEN o.total_amount
                    ELSE 0
                END
            ),
            2
        ),
        0
    )::NUMERIC(14, 2)
    FROM orders AS o
    WHERE o.customer_id = input_customer_id;
$function$;

CREATE VIEW product_inventory_summary AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    COALESCE(pc.category_name, 'Uncategorized') AS category_name,
    p.quantity_in_stock,
    p.reorder_threshold,
    CASE
        WHEN p.quantity_in_stock = 0 THEN 'out_of_stock'
        WHEN p.quantity_in_stock <= p.reorder_threshold THEN 'reorder_required'
        ELSE 'available'
    END AS inventory_status,
    p.unit_price,
    p.is_active
FROM products AS p
LEFT JOIN product_categories AS pc
    ON pc.category_id = p.category_id;

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id)::BIGINT AS order_count,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(14, 2) AS gross_order_value,
    MAX(o.created_at) AS last_order_at,
    customer_lifetime_value(c.customer_id) AS lifetime_value
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON addresses FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON payment_transactions FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;
REVOKE ALL ON product_inventory_summary FROM PUBLIC;
REVOKE ALL ON customer_order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_analyst;

GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON addresses TO app_readonly;
GRANT SELECT ON product_categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON payment_transactions TO app_readonly;
GRANT SELECT ON audit_events TO app_readonly;
GRANT SELECT ON product_inventory_summary TO app_readonly;
GRANT SELECT ON customer_order_summary TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT SELECT ON product_inventory_summary TO app_writer;
GRANT SELECT ON customer_order_summary TO app_writer;

GRANT SELECT ON customers TO app_analyst;
GRANT SELECT ON orders TO app_analyst;
GRANT SELECT ON order_items TO app_analyst;
GRANT SELECT ON products TO app_analyst;
GRANT SELECT ON payment_transactions TO app_analyst;
GRANT SELECT ON customer_order_summary TO app_analyst;
GRANT SELECT ON product_inventory_summary TO app_analyst;
GRANT EXECUTE ON FUNCTION calculate_order_total(BIGINT) TO app_writer;
GRANT EXECUTE ON FUNCTION customer_lifetime_value(BIGINT) TO app_readonly;
GRANT EXECUTE ON FUNCTION customer_lifetime_value(BIGINT) TO app_analyst;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;