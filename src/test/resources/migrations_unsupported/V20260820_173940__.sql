DROP VIEW IF EXISTS public.customer_order_summary;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.shipment;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.address;
DROP TABLE IF EXISTS public.account_status;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE public.account_status
(
    status_code varchar(32) PRIMARY KEY,
    status_label varchar(128) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    display_order integer NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_status_display_order_chk
        CHECK (display_order > 0),
    CONSTRAINT account_status_label_chk
        CHECK (length(btrim(status_label)) >= 2)
);

CREATE TABLE public.address
(
    address_id bigint PRIMARY KEY,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code varchar(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_country_code_chk
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT address_latitude_chk
        CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
    CONSTRAINT address_longitude_chk
        CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180),
    CONSTRAINT address_postal_code_chk
        CHECK (length(btrim(postal_code)) BETWEEN 3 AND 32)
);

CREATE TABLE public.customer
(
    customer_id bigint PRIMARY KEY,
    status_code varchar(32) NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    external_reference varchar(128) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    preferences json,
    tags text[] NOT NULL DEFAULT ARRAY[]::text[],
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_external_reference_uk
        UNIQUE (external_reference),
    CONSTRAINT customer_email_uk
        UNIQUE (email),
    CONSTRAINT customer_status_fk
        FOREIGN KEY (status_code)
        REFERENCES public.account_status (status_code)
        ON UPDATE CASCADE,
    CONSTRAINT customer_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.address (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT customer_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.address (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT customer_email_chk
        CHECK (position('@' IN email) > 1),
    CONSTRAINT customer_name_chk
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0),
    CONSTRAINT customer_credit_limit_chk
        CHECK (credit_limit >= 0)
);

CREATE TABLE public.product
(
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    attributes json,
    active_from timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discontinued_at timestamp with time zone,
    CONSTRAINT product_sku_uk
        UNIQUE (sku),
    CONSTRAINT product_unit_price_chk
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_chk
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_quantity_chk
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT product_reorder_threshold_chk
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_lifecycle_chk
        CHECK (discontinued_at IS NULL OR discontinued_at >= active_from)
);

CREATE TABLE public.sales_order
(
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_number varchar(40) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(16,2) NOT NULL DEFAULT 0,
    tax_total numeric(16,2) NOT NULL DEFAULT 0,
    shipping_total numeric(16,2) NOT NULL DEFAULT 0,
    discount_total numeric(16,2) NOT NULL DEFAULT 0,
    grand_total numeric(16,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamp with time zone,
    notes text,
    CONSTRAINT sales_order_number_uk
        UNIQUE (order_number),
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT sales_order_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.address (address_id)
        ON UPDATE CASCADE,
    CONSTRAINT sales_order_status_chk
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT sales_order_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_order_amounts_chk
        CHECK (
            subtotal >= 0
            AND tax_total >= 0
            AND shipping_total >= 0
            AND discount_total >= 0
            AND grand_total = subtotal + tax_total + shipping_total - discount_total
        ),
    CONSTRAINT sales_order_fulfilled_chk
        CHECK (fulfilled_at IS NULL OR fulfilled_at >= placed_at)
);

CREATE TABLE public.order_item
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    metadata json,
    CONSTRAINT order_item_order_sequence_uk
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.product (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT order_item_sequence_chk
        CHECK (item_sequence > 0),
    CONSTRAINT order_item_quantity_chk
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_chk
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_tax_rate_chk
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT order_item_discount_chk
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_total_chk
        CHECK (line_total = ((quantity * unit_price) + (quantity * unit_price * tax_rate) - discount_amount))
);

CREATE TABLE public.shipment
(
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(120),
    shipment_status varchar(32) NOT NULL DEFAULT 'ready',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    package_count integer NOT NULL DEFAULT 1,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT shipment_order_uk
        UNIQUE (order_id),
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_status_chk
        CHECK (shipment_status IN ('ready', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_package_count_chk
        CHECK (package_count > 0),
    CONSTRAINT shipment_shipping_cost_chk
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_dates_chk
        CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at)
);

CREATE TABLE public.payment_transaction
(
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(160) NOT NULL,
    payment_provider varchar(80) NOT NULL,
    payment_status varchar(32) NOT NULL,
    payment_method varchar(32) NOT NULL,
    amount numeric(16,2) NOT NULL,
    provider_response json,
    processed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_reference_uk
        UNIQUE (transaction_reference),
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_transaction_status_chk
        CHECK (payment_status IN ('authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transaction_method_chk
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_transaction_amount_chk
        CHECK (amount > 0)
);

CREATE TABLE public.audit_event
(
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_key varchar(160) NOT NULL,
    event_type varchar(64) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_payload json,
    event_time timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    correlation_id varchar(120),
    CONSTRAINT audit_event_type_chk
        CHECK (length(btrim(event_type)) >= 2),
    CONSTRAINT audit_event_entity_chk
        CHECK (length(btrim(entity_name)) >= 2 AND length(btrim(entity_key)) >= 1)
);

CREATE INDEX customer_status_idx
    ON public.customer (status_code);

CREATE INDEX customer_name_idx
    ON public.customer (lower(last_name), lower(first_name));

CREATE INDEX product_category_active_idx
    ON public.product (category_name, active_from)
    WHERE discontinued_at IS NULL;

CREATE INDEX sales_order_customer_date_idx
    ON public.sales_order (customer_id, placed_at DESC);

CREATE INDEX sales_order_status_date_idx
    ON public.sales_order (order_status, placed_at DESC);

CREATE INDEX order_item_product_idx
    ON public.order_item (product_id);

CREATE INDEX payment_transaction_order_status_idx
    ON public.payment_transaction (order_id, payment_status);

CREATE INDEX audit_event_entity_time_idx
    ON public.audit_event (entity_name, entity_key, event_time DESC);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.grand_total) FILTER (WHERE o.order_status <> 'cancelled'), 0) AS lifetime_value,
    MAX(o.placed_at) AS last_order_at,
    COALESCE(
        SUM(
            CASE
                WHEN o.order_status IN ('paid', 'processing', 'shipped', 'completed')
                THEN o.grand_total
                ELSE 0
            END
        ),
        0
    ) AS confirmed_value
FROM public.customer AS c
LEFT JOIN public.sales_order AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

REVOKE ALL ON TABLE public.account_status FROM PUBLIC;
REVOKE ALL ON TABLE public.address FROM PUBLIC;
REVOKE ALL ON TABLE public.customer FROM PUBLIC;
REVOKE ALL ON TABLE public.product FROM PUBLIC;
REVOKE ALL ON TABLE public.sales_order FROM PUBLIC;
REVOKE ALL ON TABLE public.order_item FROM PUBLIC;
REVOKE ALL ON TABLE public.shipment FROM PUBLIC;
REVOKE ALL ON TABLE public.payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE public.account_status TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.address TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.sales_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.shipment TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payment_transaction TO application_user;
GRANT INSERT ON TABLE public.audit_event TO application_user;

GRANT SELECT ON TABLE public.account_status TO reporting_user;
GRANT SELECT ON TABLE public.address TO reporting_user;
GRANT SELECT ON TABLE public.customer TO reporting_user;
GRANT SELECT ON TABLE public.product TO reporting_user;
GRANT SELECT ON TABLE public.sales_order TO reporting_user;
GRANT SELECT ON TABLE public.order_item TO reporting_user;
GRANT SELECT ON TABLE public.shipment TO reporting_user;
GRANT SELECT ON TABLE public.payment_transaction TO reporting_user;
GRANT SELECT ON TABLE public.customer_order_summary TO reporting_user;

GRANT SELECT ON TABLE public.audit_event TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO migration_owner;

ALTER TABLE public.account_status OWNER TO migration_owner;
ALTER TABLE public.address OWNER TO migration_owner;
ALTER TABLE public.customer OWNER TO migration_owner;
ALTER TABLE public.product OWNER TO migration_owner;
ALTER TABLE public.sales_order OWNER TO migration_owner;
ALTER TABLE public.order_item OWNER TO migration_owner;
ALTER TABLE public.shipment OWNER TO migration_owner;
ALTER TABLE public.payment_transaction OWNER TO migration_owner;
ALTER TABLE public.audit_event OWNER TO migration_owner;