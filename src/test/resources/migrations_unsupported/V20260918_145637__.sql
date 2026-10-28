DROP VIEW IF EXISTS migration_customer_order_summary;
DROP VIEW IF EXISTS migration_account_activity;
DROP TABLE IF EXISTS migration_order_items;
DROP TABLE IF EXISTS migration_orders;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_accounts;
DROP SEQUENCE IF EXISTS migration_account_id_seq;
DROP SEQUENCE IF EXISTS migration_customer_id_seq;
DROP SEQUENCE IF EXISTS migration_product_id_seq;
DROP SEQUENCE IF EXISTS migration_order_id_seq;
DROP SEQUENCE IF EXISTS migration_order_item_id_seq;
DROP ROLE IF EXISTS migration_app_user;
DROP ROLE IF EXISTS migration_read_only;
DROP ROLE IF EXISTS migration_read_write;
DROP ROLE IF EXISTS migration_object_owner;

CREATE ROLE migration_object_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE migration_read_write
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_read_only
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_app_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 50;

CREATE SEQUENCE migration_account_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

CREATE SEQUENCE migration_customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

CREATE SEQUENCE migration_product_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

CREATE SEQUENCE migration_order_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

CREATE SEQUENCE migration_order_item_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

CREATE TABLE migration_accounts (
    account_id bigint NOT NULL DEFAULT nextval('migration_account_id_seq'),
    account_code character varying(40) NOT NULL,
    account_name character varying(200) NOT NULL,
    account_status character varying(20) NOT NULL DEFAULT 'active',
    billing_email character varying(320),
    preferred_currency character varying(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by character varying(128) NOT NULL DEFAULT CURRENT_USER,
    metadata_text text,
    CONSTRAINT migration_accounts_pk PRIMARY KEY (account_id),
    CONSTRAINT migration_accounts_code_uq UNIQUE (account_code),
    CONSTRAINT migration_accounts_status_ck
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT migration_accounts_currency_ck
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT migration_accounts_credit_ck
        CHECK (credit_limit >= 0)
);

CREATE TABLE migration_customers (
    customer_id bigint NOT NULL DEFAULT nextval('migration_customer_id_seq'),
    account_id bigint NOT NULL,
    external_reference character varying(100) NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    email_address character varying(320) NOT NULL,
    phone_number character varying(40),
    customer_status character varying(20) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    birth_date date,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    notes text,
    CONSTRAINT migration_customers_pk PRIMARY KEY (customer_id),
    CONSTRAINT migration_customers_reference_uq UNIQUE (account_id, external_reference),
    CONSTRAINT migration_customers_email_uq UNIQUE (account_id, email_address),
    CONSTRAINT migration_customers_status_ck
        CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT migration_customers_dates_ck
        CHECK (last_seen_at IS NULL OR last_seen_at >= registered_at),
    CONSTRAINT migration_customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_products (
    product_id bigint NOT NULL DEFAULT nextval('migration_product_id_seq'),
    account_id bigint NOT NULL,
    product_code character varying(80) NOT NULL,
    product_name character varying(240) NOT NULL,
    product_description text,
    product_status character varying(20) NOT NULL DEFAULT 'available',
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    attributes_text text,
    introduced_on date NOT NULL DEFAULT CURRENT_DATE,
    discontinued_on date,
    CONSTRAINT migration_products_pk PRIMARY KEY (product_id),
    CONSTRAINT migration_products_code_uq UNIQUE (account_id, product_code),
    CONSTRAINT migration_products_status_ck
        CHECK (product_status IN ('available', 'hidden', 'discontinued')),
    CONSTRAINT migration_products_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT migration_products_tax_ck
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_products_inventory_ck
        CHECK (inventory_quantity >= 0 AND reorder_level >= 0),
    CONSTRAINT migration_products_dates_ck
        CHECK (discontinued_on IS NULL OR discontinued_on >= introduced_on),
    CONSTRAINT migration_products_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_orders (
    order_id bigint NOT NULL DEFAULT nextval('migration_order_id_seq'),
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number character varying(60) NOT NULL,
    order_status character varying(20) NOT NULL DEFAULT 'pending',
    order_currency character varying(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    shipping_address text,
    internal_notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_orders_pk PRIMARY KEY (order_id),
    CONSTRAINT migration_orders_number_uq UNIQUE (account_id, order_number),
    CONSTRAINT migration_orders_status_ck
        CHECK (order_status IN ('pending', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT migration_orders_amounts_ck
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount - discount_amount + tax_amount
        ),
    CONSTRAINT migration_orders_dates_ck
        CHECK (
            fulfilled_at IS NULL
            OR placed_at IS NULL
            OR fulfilled_at >= placed_at
        ),
    CONSTRAINT migration_orders_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT migration_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('migration_order_item_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    item_notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_order_items_pk PRIMARY KEY (order_item_id),
    CONSTRAINT migration_order_items_line_uq UNIQUE (order_id, line_number),
    CONSTRAINT migration_order_items_quantity_ck CHECK (quantity > 0),
    CONSTRAINT migration_order_items_price_ck
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0),
    CONSTRAINT migration_order_items_total_ck
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT migration_order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT migration_order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX migration_customers_account_status_idx
    ON migration_customers (account_id, customer_status, last_name, first_name);

CREATE INDEX migration_products_account_status_idx
    ON migration_products (account_id, product_status, product_name);

CREATE INDEX migration_products_low_inventory_idx
    ON migration_products (account_id, inventory_quantity, reorder_level)
    WHERE inventory_quantity <= reorder_level;

CREATE INDEX migration_orders_account_status_date_idx
    ON migration_orders (account_id, order_status, created_at DESC);

CREATE INDEX migration_orders_customer_date_idx
    ON migration_orders (customer_id, created_at DESC);

CREATE INDEX migration_order_items_product_idx
    ON migration_order_items (product_id, order_id);

CREATE VIEW migration_account_activity AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(18,2) AS gross_order_value,
    COALESCE(SUM(
        CASE
            WHEN o.order_status IN ('paid', 'fulfilled')
            THEN o.total_amount
            ELSE 0.00
        END
    ), 0.00)::numeric(18,2) AS recognized_order_value,
    MAX(o.created_at) AS latest_order_at
FROM migration_accounts AS a
LEFT JOIN migration_customers AS c
    ON c.account_id = a.account_id
LEFT JOIN migration_orders AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status;

CREATE VIEW migration_customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status,
    COUNT(o.order_id) AS order_count,
    COUNT(o.order_id) FILTER (
        WHERE o.order_status = 'fulfilled'
    ) AS fulfilled_order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(18,2) AS lifetime_order_value,
    COALESCE(AVG(o.total_amount), 0.00)::numeric(18,2) AS average_order_value,
    MAX(o.created_at) AS most_recent_order_at,
    MIN(o.created_at) AS first_order_at
FROM migration_customers AS c
LEFT JOIN migration_orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status;

GRANT USAGE ON SCHEMA public TO migration_read_write;
GRANT USAGE ON SCHEMA public TO migration_read_only;
GRANT USAGE ON SCHEMA public TO migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_accounts,
       migration_customers,
       migration_products,
       migration_orders,
       migration_order_items
    TO migration_read_write;

GRANT SELECT
    ON migration_accounts,
       migration_customers,
       migration_products,
       migration_orders,
       migration_order_items,
       migration_account_activity,
       migration_customer_order_summary
    TO migration_read_only;

GRANT SELECT, INSERT, UPDATE
    ON migration_accounts,
       migration_customers,
       migration_products,
       migration_orders,
       migration_order_items
    TO migration_app_user;

GRANT SELECT
    ON migration_account_activity,
       migration_customer_order_summary
    TO migration_app_user;

GRANT USAGE, SELECT
    ON SEQUENCE migration_account_id_seq,
                  migration_customer_id_seq,
                  migration_product_id_seq,
                  migration_order_id_seq,
                  migration_order_item_id_seq
    TO migration_read_write;

GRANT USAGE, SELECT
    ON SEQUENCE migration_account_id_seq,
                  migration_customer_id_seq,
                  migration_product_id_seq,
                  migration_order_id_seq,
                  migration_order_item_id_seq
    TO migration_app_user;

GRANT migration_read_only TO migration_app_user;
GRANT migration_read_write TO migration_app_user;
GRANT SELECT ON migration_account_activity TO migration_app_user;
GRANT SELECT ON migration_customer_order_summary TO migration_app_user;

REVOKE ALL ON migration_account_activity FROM PUBLIC;
REVOKE ALL ON migration_customer_order_summary FROM PUBLIC;
REVOKE ALL ON migration_accounts FROM PUBLIC;
REVOKE ALL ON migration_customers FROM PUBLIC;
REVOKE ALL ON migration_products FROM PUBLIC;
REVOKE ALL ON migration_orders FROM PUBLIC;
REVOKE ALL ON migration_order_items FROM PUBLIC;

GRANT SELECT ON migration_account_activity TO migration_read_only;
GRANT SELECT ON migration_customer_order_summary TO migration_read_only;