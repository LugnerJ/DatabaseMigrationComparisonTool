DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_customer_accounts;
DROP FUNCTION IF EXISTS calculate_order_total(bigint);
DROP INDEX IF EXISTS ix_order_items_order_id;
DROP INDEX IF EXISTS ix_order_items_product_id;
DROP INDEX IF EXISTS ix_orders_customer_id;
DROP INDEX IF EXISTS ix_customers_email;
DROP TABLE IF EXISTS order_status_history;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_accounts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS currencies;
DROP TABLE IF EXISTS audit_events;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS application_owner;
CREATE ROLE application_owner NOLOGIN;
CREATE ROLE application_reader NOLOGIN;
CREATE ROLE application_writer NOLOGIN;
CREATE USER reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;
CREATE TABLE currencies (
    currency_code varchar(3) PRIMARY KEY,
    currency_name varchar(120) NOT NULL,
    decimal_places smallint NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    preferred_currency_code varchar(3) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'pending',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    CONSTRAINT uq_customers_external_reference UNIQUE (external_reference),
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT fk_customers_currency
        FOREIGN KEY (preferred_currency_code)
        REFERENCES currencies (currency_code)
);
CREATE TABLE customer_accounts (
    account_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    account_number varchar(40) NOT NULL,
    account_type varchar(30) NOT NULL,
    available_balance numeric(19,4) NOT NULL DEFAULT 0,
    reserved_balance numeric(19,4) NOT NULL DEFAULT 0,
    credit_limit numeric(19,4) NOT NULL DEFAULT 0,
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamp with time zone,
    CONSTRAINT uq_customer_accounts_number UNIQUE (account_number),
    CONSTRAINT fk_customer_accounts_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
);
CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    currency_code varchar(3) NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT fk_products_currency
        FOREIGN KEY (currency_code)
        REFERENCES currencies (currency_code)
);
CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    account_id bigint,
    order_number varchar(50) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code varchar(3) NOT NULL,
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_orders_order_number UNIQUE (order_number),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_account
        FOREIGN KEY (account_id)
        REFERENCES customer_accounts (account_id),
    CONSTRAINT fk_orders_currency
        FOREIGN KEY (currency_code)
        REFERENCES currencies (currency_code)
);
CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id),
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
);
CREATE TABLE order_status_history (
    status_history_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    previous_status varchar(30),
    current_status varchar(30) NOT NULL,
    changed_by varchar(160) NOT NULL,
    change_reason text,
    changed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_status_history_order
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
);
CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_category varchar(80) NOT NULL,
    event_action varchar(120) NOT NULL,
    actor_identifier varchar(160),
    entity_type varchar(100),
    entity_identifier varchar(160),
    event_payload json,
    request_identifier uuid,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX ix_customers_email
    ON customers (lower(email));
CREATE INDEX ix_orders_customer_id
    ON orders (customer_id, created_at DESC);
CREATE INDEX ix_order_items_order_id
    ON order_items (order_id);
CREATE INDEX ix_order_items_product_id
    ON order_items (product_id);
CREATE INDEX ix_audit_events_category_time
    ON audit_events (event_category, occurred_at DESC);
CREATE FUNCTION calculate_order_total(input_order_id bigint)
RETURNS numeric(19,4)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            (
                (oi.quantity::numeric * oi.unit_price)
                - oi.discount_amount
                + oi.tax_amount
            )
        ),
        0
    )::numeric(19,4)
    FROM order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;
CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.email,
    c.account_status,
    COUNT(DISTINCT o.order_id)::bigint AS order_count,
    COUNT(DISTINCT CASE
        WHEN o.order_status IN ('paid', 'processing', 'fulfilled')
        THEN o.order_id
        ELSE NULL
    END)::bigint AS completed_or_active_order_count,
    COALESCE(SUM(
        CASE
            WHEN o.order_status NOT IN ('cancelled', 'draft')
            THEN o.total_amount
            ELSE 0
        END
    ), 0)::numeric(19,4) AS lifetime_order_value,
    MAX(o.created_at) AS most_recent_order_at,
    COALESCE(SUM(
        CASE
            WHEN o.created_at >= CURRENT_TIMESTAMP - INTERVAL '90 days'
             AND o.order_status NOT IN ('cancelled', 'draft')
            THEN o.total_amount
            ELSE 0
        END
    ), 0)::numeric(19,4) AS trailing_ninety_day_value
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.display_name,
    c.email,
    c.account_status;
CREATE VIEW active_customer_accounts AS
SELECT
    ca.account_id,
    ca.account_number,
    ca.account_type,
    ca.customer_id,
    c.external_reference,
    c.display_name,
    c.email,
    ca.available_balance,
    ca.reserved_balance,
    (
        ca.available_balance
        + ca.reserved_balance
        + ca.credit_limit
    )::numeric(19,4) AS total_account_capacity,
    (
        ca.available_balance
        - ca.reserved_balance
    )::numeric(19,4) AS spendable_balance,
    ca.opened_at
FROM customer_accounts AS ca
JOIN customers AS c
    ON c.customer_id = ca.customer_id
WHERE ca.closed_at IS NULL
  AND c.account_status = 'active';
GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT SELECT ON currencies TO application_reader;
GRANT SELECT ON customers TO application_reader;
GRANT SELECT ON customer_accounts TO application_reader;
GRANT SELECT ON products TO application_reader;
GRANT SELECT ON orders TO application_reader;
GRANT SELECT ON order_items TO application_reader;
GRANT SELECT ON order_status_history TO application_reader;
GRANT SELECT ON customer_order_summary TO application_reader;
GRANT SELECT ON active_customer_accounts TO application_reader;
GRANT SELECT ON currencies TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_accounts TO application_writer;
GRANT SELECT, INSERT, UPDATE ON products TO application_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO application_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_writer;
GRANT SELECT, INSERT ON order_status_history TO application_writer;
GRANT SELECT, INSERT ON audit_events TO application_writer;
GRANT EXECUTE ON FUNCTION calculate_order_total(bigint) TO application_reader;
GRANT EXECUTE ON FUNCTION calculate_order_total(bigint) TO application_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;
GRANT application_reader TO reporting_user;
GRANT application_writer TO reporting_user;
GRANT application_owner TO application_writer;
REVOKE DELETE ON customers FROM application_writer;
REVOKE DELETE ON customer_accounts FROM application_writer;
REVOKE DELETE ON products FROM application_writer;
REVOKE DELETE ON orders FROM application_writer;
REVOKE DELETE ON order_items FROM application_writer;
REVOKE DELETE ON audit_events FROM application_writer;
REVOKE ALL ON audit_events FROM application_reader;
GRANT SELECT ON audit_events TO application_owner;
GRANT INSERT, SELECT, UPDATE, DELETE ON audit_events TO application_owner;
GRANT ALL PRIVILEGES ON currencies TO application_owner;
GRANT ALL PRIVILEGES ON customers TO application_owner;
GRANT ALL PRIVILEGES ON customer_accounts TO application_owner;
GRANT ALL PRIVILEGES ON products TO application_owner;
GRANT ALL PRIVILEGES ON orders TO application_owner;
GRANT ALL PRIVILEGES ON order_items TO application_owner;
GRANT ALL PRIVILEGES ON order_status_history TO application_owner;
GRANT ALL PRIVILEGES ON audit_events TO application_owner;
GRANT ALL PRIVILEGES ON customer_order_summary TO application_owner;
GRANT ALL PRIVILEGES ON active_customer_accounts TO application_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO application_owner;