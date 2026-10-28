DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;

DROP INDEX IF EXISTS ix_customers_email;
DROP INDEX IF EXISTS ix_products_category_id;
DROP INDEX IF EXISTS ix_products_sku;
DROP INDEX IF EXISTS ix_sales_orders_customer_id;
DROP INDEX IF EXISTS ix_sales_orders_status;
DROP INDEX IF EXISTS ix_order_items_order_id;
DROP INDEX IF EXISTS ix_shipments_order_id;
DROP INDEX IF EXISTS ix_audit_events_created_at;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE addresses (
    address_id bigserial PRIMARY KEY,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_country_code_format
        CHECK (country_code = upper(country_code) AND length(country_code) = 2)
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    billing_address_id bigint REFERENCES addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id bigint REFERENCES addresses(address_id) ON DELETE RESTRICT,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customers_account_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_email_normalized
        CHECK (email = lower(email))
);

CREATE TABLE product_categories (
    category_id bigserial PRIMARY KEY,
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(150) NOT NULL,
    description text,
    parent_category_id bigint REFERENCES product_categories(category_id) ON DELETE RESTRICT,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES product_categories(category_id) ON DELETE RESTRICT,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2),
    quantity_in_stock integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_active boolean NOT NULL DEFAULT true,
    released_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_stock_valid
        CHECK (quantity_in_stock >= 0 AND reorder_level >= 0),
    CONSTRAINT products_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams > 0)
);

CREATE TABLE sales_orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    billing_address_id bigint NOT NULL REFERENCES addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id bigint NOT NULL REFERENCES addresses(address_id) ON DELETE RESTRICT,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    CONSTRAINT sales_orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT sales_orders_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3),
    CONSTRAINT sales_orders_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_orders(order_id) ON DELETE RESTRICT,
    transaction_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3)
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_orders(order_id) ON DELETE RESTRICT,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_sequence_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_items (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    order_item_id bigint NOT NULL REFERENCES order_items(order_item_id) ON DELETE RESTRICT,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_identifier uuid NOT NULL DEFAULT gen_random_uuid(),
    actor_username varchar(120),
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(120),
    event_payload text,
    client_address inet,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_identifier_unique
        UNIQUE (event_identifier)
);

CREATE INDEX ix_customers_email
    ON customers (lower(email));

CREATE INDEX ix_products_category_id
    ON products (category_id);

CREATE INDEX ix_products_sku
    ON products (sku);

CREATE INDEX ix_sales_orders_customer_id
    ON sales_orders (customer_id);

CREATE INDEX ix_sales_orders_status
    ON sales_orders (order_status, placed_at);

CREATE INDEX ix_order_items_order_id
    ON order_items (order_id);

CREATE INDEX ix_shipments_order_id
    ON shipments (order_id);

CREATE INDEX ix_audit_events_created_at
    ON audit_events (created_at DESC);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    count(DISTINCT o.order_id) AS order_count,
    coalesce(sum(o.total_amount), 0.00) AS lifetime_order_value,
    coalesce(
        max(
            CASE
                WHEN o.order_status IN ('paid', 'processing', 'shipped', 'completed')
                THEN o.placed_at
                ELSE NULL
            END
        ),
        c.registered_at
    ) AS last_qualifying_order_at,
    CASE
        WHEN count(DISTINCT o.order_id) = 0 THEN 'new'
        WHEN coalesce(sum(o.total_amount), 0.00) >= 10000 THEN 'platinum'
        WHEN coalesce(sum(o.total_amount), 0.00) >= 5000 THEN 'gold'
        WHEN coalesce(sum(o.total_amount), 0.00) >= 1000 THEN 'silver'
        ELSE 'standard'
    END AS customer_segment
FROM customers AS c
LEFT JOIN sales_orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.registered_at;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON sales_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT ON customer_order_summary TO app_reporting;
GRANT SELECT ON customer_order_summary TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT app_reader TO app_reporting;
GRANT app_reader TO app_writer;