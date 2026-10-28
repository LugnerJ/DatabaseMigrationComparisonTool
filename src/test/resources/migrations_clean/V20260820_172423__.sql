DROP VIEW IF EXISTS customer_account_summary;
DROP VIEW IF EXISTS order_fulfillment_summary;
DROP VIEW IF EXISTS product_inventory_summary;

DROP FUNCTION IF EXISTS calculate_order_total(integer);
DROP FUNCTION IF EXISTS calculate_customer_balance(integer);

DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_record;
DROP TABLE IF EXISTS order_line_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS audit_event;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE application_setting (
    setting_id integer PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    setting_group varchar(80) NOT NULL DEFAULT 'general',
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    created_by varchar(120) NOT NULL DEFAULT CURRENT_USER,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_effective_period_chk
        CHECK (
            effective_until IS NULL
            OR effective_until > effective_from
        ),
    CONSTRAINT application_setting_key_format_chk
        CHECK (length(trim(setting_key)) >= 3)
);

CREATE TABLE customer_account (
    customer_id integer PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    account_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    preferred_currency varchar(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    profile_metadata json,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_activity_at timestamptz,
    CONSTRAINT customer_account_status_chk
        CHECK (
            account_status IN (
                'active',
                'inactive',
                'suspended',
                'prospect'
            )
        ),
    CONSTRAINT customer_account_credit_limit_chk
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_account_currency_chk
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_account_email_chk
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE product_inventory (
    product_id integer PRIMARY KEY,
    stock_keeping_unit varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_inventory_price_chk
        CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_tax_chk
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_inventory_quantity_chk
        CHECK (
            quantity_on_hand >= 0
            AND quantity_reserved >= 0
        ),
    CONSTRAINT product_inventory_reservation_chk
        CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT product_inventory_reorder_chk
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE sales_order (
    order_id integer PRIMARY KEY,
    customer_id integer NOT NULL,
    order_number varchar(70) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    order_currency varchar(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    customer_note text,
    internal_note text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    confirmed_at timestamptz,
    cancelled_at timestamptz,
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_status_chk
        CHECK (
            order_status IN (
                'pending',
                'confirmed',
                'processing',
                'shipped',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT sales_order_currency_chk
        CHECK (order_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_order_amounts_chk
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT sales_order_total_formula_chk
        CHECK (
            total_amount =
                subtotal_amount
                - discount_amount
                + tax_amount
                + shipping_amount
        )
);

CREATE TABLE order_line_item (
    line_item_id integer PRIMARY KEY,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    line_sequence integer NOT NULL,
    quantity_ordered integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL DEFAULT 0.00,
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    item_note text,
    CONSTRAINT order_line_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_line_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product_inventory(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_line_item_order_sequence_uk
        UNIQUE (order_id, line_sequence),
    CONSTRAINT order_line_item_sequence_chk
        CHECK (line_sequence > 0),
    CONSTRAINT order_line_item_quantity_chk
        CHECK (quantity_ordered > 0),
    CONSTRAINT order_line_item_amounts_chk
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_line_item_status_chk
        CHECK (
            fulfillment_status IN (
                'unfulfilled',
                'allocated',
                'packed',
                'shipped',
                'cancelled'
            )
        )
);

CREATE TABLE shipment_record (
    shipment_id integer PRIMARY KEY,
    order_id integer NOT NULL,
    shipment_reference varchar(100) NOT NULL UNIQUE,
    carrier_name varchar(100),
    tracking_number varchar(180),
    shipment_status varchar(30) NOT NULL DEFAULT 'ready',
    shipped_at timestamptz,
    delivered_at timestamptz,
    destination_address json NOT NULL,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_record_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_record_status_chk
        CHECK (
            shipment_status IN (
                'ready',
                'in_transit',
                'delivered',
                'returned',
                'lost'
            )
        ),
    CONSTRAINT shipment_record_cost_chk
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_record_dates_chk
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE payment_transaction (
    payment_id integer PRIMARY KEY,
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    initiated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at timestamptz,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order(order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_method_chk
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'cash',
                'voucher',
                'credit'
            )
        ),
    CONSTRAINT payment_transaction_status_chk
        CHECK (
            payment_status IN (
                'initiated',
                'authorized',
                'settled',
                'failed',
                'refunded'
            )
        ),
    CONSTRAINT payment_transaction_amount_chk
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_event (
    audit_event_id integer PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL DEFAULT CURRENT_USER,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    request_identifier varchar(160),
    event_successful boolean NOT NULL DEFAULT true,
    event_payload json,
    source_application varchar(120),
    source_address varchar(120)
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, last_activity_at);

CREATE INDEX product_inventory_category_idx
    ON product_inventory (category_name, is_discontinued);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, placed_at);

CREATE INDEX order_line_item_product_idx
    ON order_line_item (product_id, fulfillment_status);

CREATE INDEX shipment_record_order_status_idx
    ON shipment_record (order_id, shipment_status);

CREATE INDEX payment_transaction_customer_status_idx
    ON payment_transaction (customer_id, payment_status, initiated_at);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp);

CREATE FUNCTION calculate_order_total(input_order_id integer)
RETURNS numeric(14,2)
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            (quantity_ordered::numeric * unit_price)
            - discount_amount
            + tax_amount
        ),
        0.00
    )::numeric(14,2)
    FROM order_line_item
    WHERE order_id = input_order_id;
$function$;

CREATE FUNCTION calculate_customer_balance(input_customer_id integer)
RETURNS numeric(14,2)
LANGUAGE sql
STABLE
AS $function$
    SELECT (
        COALESCE(
            (
                SELECT SUM(total_amount)
                FROM sales_order
                WHERE customer_id = input_customer_id
                  AND order_status IN (
                      'confirmed',
                      'processing',
                      'shipped'
                  )
            ),
            0.00
        )
        -
        COALESCE(
            (
                SELECT SUM(amount)
                FROM payment_transaction
                WHERE customer_id = input_customer_id
                  AND payment_status IN (
                      'authorized',
                      'settled'
                  )
            ),
            0.00
        )
    )::numeric(14,2);
$function$;

CREATE VIEW customer_account_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.account_status,
    c.credit_limit,
    COUNT(DISTINCT o.order_id)::integer AS order_count,
    COALESCE(SUM(DISTINCT o.total_amount), 0.00)::numeric(14,2)
        AS lifetime_order_value,
    COALESCE(SUM(DISTINCT p.amount), 0.00)::numeric(14,2)
        AS lifetime_payment_value,
    (
        COALESCE(SUM(DISTINCT o.total_amount), 0.00)
        - COALESCE(SUM(DISTINCT p.amount), 0.00)
    )::numeric(14,2) AS calculated_balance,
    MAX(o.placed_at) AS most_recent_order_at,
    CASE
        WHEN c.account_status = 'suspended' THEN 'restricted'
        WHEN COALESCE(SUM(DISTINCT o.total_amount), 0.00) > c.credit_limit
             AND c.credit_limit > 0 THEN 'over_limit'
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'new'
        ELSE 'established'
    END AS relationship_segment
FROM customer_account AS c
LEFT JOIN sales_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN payment_transaction AS p
    ON p.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.account_status,
    c.credit_limit;

CREATE VIEW order_fulfillment_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.placed_at,
    COUNT(DISTINCT li.line_item_id)::integer AS line_count,
    COALESCE(SUM(DISTINCT li.quantity_ordered), 0)::integer
        AS ordered_quantity,
    COALESCE(SUM(DISTINCT li.line_total), 0.00)::numeric(14,2)
        AS calculated_line_total,
    COUNT(DISTINCT s.shipment_id)::integer AS shipment_count,
    COALESCE(
        STRING_AGG(
            DISTINCT s.shipment_status,
            ', ' ORDER BY s.shipment_status
        ),
        'not shipped'
    ) AS shipment_statuses,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'closed'
        WHEN COUNT(DISTINCT s.shipment_id) = 0 THEN 'awaiting shipment'
        WHEN BOOL_AND(s.shipment_status = 'delivered') THEN 'delivered'
        WHEN BOOL_OR(s.shipment_status = 'in_transit') THEN 'in transit'
        ELSE 'partially processed'
    END AS fulfillment_stage
FROM sales_order AS o
LEFT JOIN order_line_item AS li
    ON li.order_id = o.order_id
LEFT JOIN shipment_record AS s
    ON s.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.placed_at;

CREATE VIEW product_inventory_summary AS
SELECT
    p.product_id,
    p.stock_keeping_unit,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.quantity_on_hand,
    p.quantity_reserved,
    (
        p.quantity_on_hand - p.quantity_reserved
    )::integer AS quantity_available,
    COALESCE(SUM(li.quantity_ordered), 0)::integer
        AS total_units_ordered,
    CASE
        WHEN p.is_discontinued THEN 'discontinued'
        WHEN p.quantity_on_hand - p.quantity_reserved <= 0
            THEN 'out of stock'
        WHEN p.quantity_on_hand - p.quantity_reserved <= p.reorder_threshold
            THEN 'reorder'
        ELSE 'available'
    END AS inventory_state
FROM product_inventory AS p
LEFT JOIN order_line_item AS li
    ON li.product_id = p.product_id
GROUP BY
    p.product_id,
    p.stock_keeping_unit,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.quantity_on_hand,
    p.quantity_reserved,
    p.reorder_threshold,
    p.is_discontinued;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON application_setting,
       customer_account,
       product_inventory,
       sales_order,
       order_line_item,
       shipment_record,
       payment_transaction,
       audit_event
    TO application_writer;

GRANT SELECT
    ON customer_account_summary,
       order_fulfillment_summary,
       product_inventory_summary
    TO reporting_reader;

GRANT EXECUTE
    ON FUNCTION calculate_order_total(integer),
       calculate_customer_balance(integer)
    TO application_writer,
       reporting_reader;

REVOKE ALL
    ON application_setting,
       customer_account,
       product_inventory,
       sales_order,
       order_line_item,
       shipment_record,
       payment_transaction,
       audit_event
    FROM PUBLIC;

REVOKE ALL
    ON customer_account_summary,
       order_fulfillment_summary,
       product_inventory_summary
    FROM PUBLIC;

REVOKE ALL
    ON FUNCTION calculate_order_total(integer),
       calculate_customer_balance(integer)
    FROM PUBLIC;

GRANT SELECT
    ON customer_account_summary,
       order_fulfillment_summary,
       product_inventory_summary
    TO application_writer;

GRANT ALL PRIVILEGES
    ON application_setting,
       customer_account,
       product_inventory,
       sales_order,
       order_line_item,
       shipment_record,
       payment_transaction,
       audit_event
    TO migration_owner;

GRANT SELECT
    ON customer_account_summary,
       order_fulfillment_summary,
       product_inventory_summary
    TO migration_owner;

GRANT EXECUTE
    ON FUNCTION calculate_order_total(integer),
       calculate_customer_balance(integer)
    TO migration_owner;