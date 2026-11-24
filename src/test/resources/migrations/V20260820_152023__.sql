DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.inventory_position_summary;
DROP VIEW IF EXISTS public.account_activity_summary;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.inventory_transaction;
DROP TABLE IF EXISTS public.inventory_item;
DROP TABLE IF EXISTS public.customer_account;
DROP TABLE IF EXISTS public.account_user;
DROP TABLE IF EXISTS public.application_user;
DROP SEQUENCE IF EXISTS public.order_item_id_seq;
DROP SEQUENCE IF EXISTS public.sales_order_id_seq;
DROP SEQUENCE IF EXISTS public.inventory_transaction_id_seq;
DROP SEQUENCE IF EXISTS public.inventory_item_id_seq;
DROP SEQUENCE IF EXISTS public.customer_account_id_seq;
DROP SEQUENCE IF EXISTS public.account_user_id_seq;
DROP SEQUENCE IF EXISTS public.application_user_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SEQUENCE public.application_user_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.account_user_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.customer_account_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.inventory_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.inventory_transaction_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.sales_order_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.application_user (
    user_id bigint NOT NULL DEFAULT nextval('public.application_user_id_seq'),
    external_reference text NOT NULL,
    email_address text NOT NULL,
    display_name text NOT NULL,
    password_digest text NOT NULL,
    user_status text NOT NULL DEFAULT 'active',
    preferred_locale text NOT NULL DEFAULT 'en-US',
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_user_pk PRIMARY KEY (user_id),
    CONSTRAINT application_user_external_reference_uq UNIQUE (external_reference),
    CONSTRAINT application_user_email_uq UNIQUE (email_address),
    CONSTRAINT application_user_status_ck CHECK (user_status IN ('active', 'inactive', 'locked', 'pending')),
    CONSTRAINT application_user_email_ck CHECK (position('@' IN email_address) > 1),
    CONSTRAINT application_user_name_ck CHECK (length(btrim(display_name)) BETWEEN 1 AND 200)
);

CREATE TABLE public.account_user (
    account_user_id bigint NOT NULL DEFAULT nextval('public.account_user_id_seq'),
    user_id bigint NOT NULL,
    account_role text NOT NULL DEFAULT 'member',
    granted_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revoked_at timestamp with time zone,
    is_primary_contact boolean NOT NULL DEFAULT false,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT account_user_pk PRIMARY KEY (account_user_id),
    CONSTRAINT account_user_role_ck CHECK (account_role IN ('owner', 'administrator', 'member', 'billing')),
    CONSTRAINT account_user_dates_ck CHECK (revoked_at IS NULL OR revoked_at >= granted_at),
    CONSTRAINT account_user_user_uq UNIQUE (user_id, account_role)
);

CREATE TABLE public.customer_account (
    account_id bigint NOT NULL DEFAULT nextval('public.customer_account_id_seq'),
    account_number text NOT NULL,
    legal_name text NOT NULL,
    trading_name text,
    account_status text NOT NULL DEFAULT 'prospect',
    credit_limit numeric(15,2) NOT NULL DEFAULT 0.00,
    current_balance numeric(15,2) NOT NULL DEFAULT 0.00,
    tax_identifier text,
    billing_email text,
    phone_number text,
    opened_at date NOT NULL DEFAULT CURRENT_DATE,
    closed_at date,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by bigint NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_account_pk PRIMARY KEY (account_id),
    CONSTRAINT customer_account_number_uq UNIQUE (account_number),
    CONSTRAINT customer_account_status_ck CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_account_credit_ck CHECK (credit_limit >= 0.00),
    CONSTRAINT customer_account_balance_ck CHECK (current_balance >= -credit_limit),
    CONSTRAINT customer_account_dates_ck CHECK (closed_at IS NULL OR closed_at >= opened_at),
    CONSTRAINT customer_account_email_ck CHECK (billing_email IS NULL OR position('@' IN billing_email) > 1)
);

CREATE TABLE public.inventory_item (
    inventory_item_id bigint NOT NULL DEFAULT nextval('public.inventory_item_id_seq'),
    sku text NOT NULL,
    item_name text NOT NULL,
    item_description text,
    category_name text NOT NULL,
    unit_of_measure text NOT NULL DEFAULT 'each',
    unit_price numeric(15,2) NOT NULL DEFAULT 0.00,
    reorder_level numeric(15,3) NOT NULL DEFAULT 0.000,
    reorder_quantity numeric(15,3) NOT NULL DEFAULT 0.000,
    available_quantity numeric(15,3) NOT NULL DEFAULT 0.000,
    reserved_quantity numeric(15,3) NOT NULL DEFAULT 0.000,
    discontinued_at timestamp with time zone,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_item_pk PRIMARY KEY (inventory_item_id),
    CONSTRAINT inventory_item_sku_uq UNIQUE (sku),
    CONSTRAINT inventory_item_price_ck CHECK (unit_price >= 0.00),
    CONSTRAINT inventory_item_reorder_level_ck CHECK (reorder_level >= 0.000),
    CONSTRAINT inventory_item_reorder_quantity_ck CHECK (reorder_quantity >= 0.000),
    CONSTRAINT inventory_item_available_ck CHECK (available_quantity >= 0.000),
    CONSTRAINT inventory_item_reserved_ck CHECK (reserved_quantity >= 0.000),
    CONSTRAINT inventory_item_reserved_total_ck CHECK (reserved_quantity <= available_quantity)
);

CREATE TABLE public.sales_order (
    sales_order_id bigint NOT NULL DEFAULT nextval('public.sales_order_id_seq'),
    order_number text NOT NULL,
    account_id bigint NOT NULL,
    ordered_by bigint NOT NULL,
    order_status text NOT NULL DEFAULT 'draft',
    currency_code character(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    requested_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    notes text,
    CONSTRAINT sales_order_pk PRIMARY KEY (sales_order_id),
    CONSTRAINT sales_order_number_uq UNIQUE (order_number),
    CONSTRAINT sales_order_status_ck CHECK (order_status IN ('draft', 'submitted', 'confirmed', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_order_amounts_ck CHECK (
        subtotal_amount >= 0.00
        AND discount_amount >= 0.00
        AND tax_amount >= 0.00
        AND shipping_amount >= 0.00
        AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT sales_order_dates_ck CHECK (
        submitted_at IS NULL OR submitted_at >= requested_at
    ),
    CONSTRAINT sales_order_fulfillment_ck CHECK (
        fulfilled_at IS NULL OR submitted_at IS NOT NULL AND fulfilled_at >= submitted_at
    )
);

CREATE TABLE public.order_item (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_item_id_seq'),
    sales_order_id bigint NOT NULL,
    inventory_item_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(15,3) NOT NULL,
    unit_price numeric(15,2) NOT NULL,
    discount_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(15,2) NOT NULL DEFAULT 0.00,
    line_total numeric(15,2) NOT NULL,
    fulfillment_status text NOT NULL DEFAULT 'unfulfilled',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_pk PRIMARY KEY (order_item_id),
    CONSTRAINT order_item_line_uq UNIQUE (sales_order_id, line_number),
    CONSTRAINT order_item_product_uq UNIQUE (sales_order_id, inventory_item_id),
    CONSTRAINT order_item_quantity_ck CHECK (quantity > 0.000),
    CONSTRAINT order_item_price_ck CHECK (unit_price >= 0.00),
    CONSTRAINT order_item_discount_ck CHECK (discount_amount >= 0.00),
    CONSTRAINT order_item_tax_ck CHECK (tax_amount >= 0.00),
    CONSTRAINT order_item_total_ck CHECK (line_total = quantity * unit_price - discount_amount + tax_amount),
    CONSTRAINT order_item_status_ck CHECK (fulfillment_status IN ('unfulfilled', 'allocated', 'partially_fulfilled', 'fulfilled', 'cancelled'))
);

CREATE TABLE public.inventory_transaction (
    inventory_transaction_id bigint NOT NULL DEFAULT nextval('public.inventory_transaction_id_seq'),
    inventory_item_id bigint NOT NULL,
    sales_order_id bigint,
    transaction_type text NOT NULL,
    quantity_change numeric(15,3) NOT NULL,
    quantity_after numeric(15,3) NOT NULL,
    transaction_reason text NOT NULL,
    performed_by bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reference_code text,
    details jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT inventory_transaction_pk PRIMARY KEY (inventory_transaction_id),
    CONSTRAINT inventory_transaction_type_ck CHECK (transaction_type IN ('receipt', 'reservation', 'release', 'shipment', 'adjustment', 'return')),
    CONSTRAINT inventory_transaction_quantity_ck CHECK (quantity_change <> 0.000),
    CONSTRAINT inventory_transaction_after_ck CHECK (quantity_after >= 0.000)
);

ALTER SEQUENCE public.application_user_id_seq OWNED BY public.application_user.user_id;
ALTER SEQUENCE public.account_user_id_seq OWNED BY public.account_user.account_user_id;
ALTER SEQUENCE public.customer_account_id_seq OWNED BY public.customer_account.account_id;
ALTER SEQUENCE public.inventory_item_id_seq OWNED BY public.inventory_item.inventory_item_id;
ALTER SEQUENCE public.inventory_transaction_id_seq OWNED BY public.inventory_transaction.inventory_transaction_id;
ALTER SEQUENCE public.sales_order_id_seq OWNED BY public.sales_order.sales_order_id;
ALTER SEQUENCE public.order_item_id_seq OWNED BY public.order_item.order_item_id;

CREATE INDEX application_user_status_idx
    ON public.application_user (user_status, created_at DESC);

CREATE INDEX account_user_account_role_idx
    ON public.account_user (account_role, granted_at DESC);

CREATE INDEX customer_account_status_idx
    ON public.customer_account (account_status, legal_name);

CREATE INDEX inventory_item_category_idx
    ON public.inventory_item (category_name, item_name);

CREATE INDEX inventory_item_reorder_idx
    ON public.inventory_item (available_quantity, reorder_level);

CREATE INDEX sales_order_account_status_idx
    ON public.sales_order (account_id, order_status, requested_at DESC);

CREATE INDEX sales_order_requested_idx
    ON public.sales_order (requested_at DESC, order_status);

CREATE INDEX order_item_product_idx
    ON public.order_item (inventory_item_id, fulfillment_status);

CREATE INDEX inventory_transaction_item_time_idx
    ON public.inventory_transaction (inventory_item_id, occurred_at DESC);

CREATE INDEX inventory_transaction_order_idx
    ON public.inventory_transaction (sales_order_id, occurred_at DESC);

ALTER TABLE public.account_user
    ADD CONSTRAINT account_user_user_fk
    FOREIGN KEY (user_id) REFERENCES public.application_user (user_id);

ALTER TABLE public.customer_account
    ADD CONSTRAINT customer_account_creator_fk
    FOREIGN KEY (created_by) REFERENCES public.application_user (user_id);

ALTER TABLE public.sales_order
    ADD CONSTRAINT sales_order_account_fk
    FOREIGN KEY (account_id) REFERENCES public.customer_account (account_id);

ALTER TABLE public.sales_order
    ADD CONSTRAINT sales_order_user_fk
    FOREIGN KEY (ordered_by) REFERENCES public.application_user (user_id);

ALTER TABLE public.order_item
    ADD CONSTRAINT order_item_order_fk
    FOREIGN KEY (sales_order_id) REFERENCES public.sales_order (sales_order_id);

ALTER TABLE public.order_item
    ADD CONSTRAINT order_item_inventory_fk
    FOREIGN KEY (inventory_item_id) REFERENCES public.inventory_item (inventory_item_id);

ALTER TABLE public.inventory_transaction
    ADD CONSTRAINT inventory_transaction_item_fk
    FOREIGN KEY (inventory_item_id) REFERENCES public.inventory_item (inventory_item_id);

ALTER TABLE public.inventory_transaction
    ADD CONSTRAINT inventory_transaction_order_fk
    FOREIGN KEY (sales_order_id) REFERENCES public.sales_order (sales_order_id);

ALTER TABLE public.inventory_transaction
    ADD CONSTRAINT inventory_transaction_user_fk
    FOREIGN KEY (performed_by) REFERENCES public.application_user (user_id);

CREATE VIEW public.customer_order_summary AS
SELECT
    ca.account_id,
    ca.account_number,
    ca.legal_name,
    ca.account_status,
    count(DISTINCT so.sales_order_id) AS order_count,
    count(oi.order_item_id) AS line_count,
    coalesce(sum(oi.quantity), 0.000)::numeric(15,3) AS total_units_ordered,
    coalesce(sum(oi.line_total), 0.00)::numeric(15,2) AS gross_order_value,
    coalesce(sum(so.tax_amount), 0.00)::numeric(15,2) AS total_tax_value,
    max(so.requested_at) AS most_recent_order_at
FROM public.customer_account AS ca
LEFT JOIN public.sales_order AS so
    ON so.account_id = ca.account_id
LEFT JOIN public.order_item AS oi
    ON oi.sales_order_id = so.sales_order_id
GROUP BY
    ca.account_id,
    ca.account_number,
    ca.legal_name,
    ca.account_status;

CREATE VIEW public.inventory_position_summary AS
SELECT
    ii.inventory_item_id,
    ii.sku,
    ii.item_name,
    ii.category_name,
    ii.unit_of_measure,
    ii.available_quantity,
    ii.reserved_quantity,
    ii.available_quantity - ii.reserved_quantity AS free_quantity,
    ii.reorder_level,
    ii.reorder_quantity,
    CASE
        WHEN ii.available_quantity - ii.reserved_quantity <= 0.000 THEN 'out_of_stock'
        WHEN ii.available_quantity - ii.reserved_quantity <= ii.reorder_level THEN 'reorder_required'
        WHEN ii.discontinued_at IS NOT NULL THEN 'discontinued'
        ELSE 'sufficient'
    END AS replenishment_status,
    ii.unit_price,
    (ii.available_quantity * ii.unit_price)::numeric(15,2) AS inventory_value
FROM public.inventory_item AS ii;

CREATE VIEW public.account_activity_summary AS
SELECT
    au.user_id,
    au.external_reference,
    au.email_address,
    au.display_name,
    au.user_status,
    count(DISTINCT so.sales_order_id) AS orders_created,
    count(DISTINCT it.inventory_transaction_id) AS inventory_transactions_performed,
    coalesce(sum(
        CASE
            WHEN so.order_status IN ('submitted', 'confirmed', 'fulfilled')
            THEN so.total_amount
            ELSE 0.00
        END
    ), 0.00)::numeric(15,2) AS submitted_order_value,
    max(GREATEST(
        coalesce(so.requested_at, '-infinity'::timestamp with time zone),
        coalesce(it.occurred_at, '-infinity'::timestamp with time zone)
    )) AS last_activity_at
FROM public.application_user AS au
LEFT JOIN public.sales_order AS so
    ON so.ordered_by = au.user_id
LEFT JOIN public.inventory_transaction AS it
    ON it.performed_by = au.user_id
GROUP BY
    au.user_id,
    au.external_reference,
    au.email_address,
    au.display_name,
    au.user_status;

REVOKE ALL ON TABLE public.application_user FROM PUBLIC;
REVOKE ALL ON TABLE public.account_user FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_account FROM PUBLIC;
REVOKE ALL ON TABLE public.inventory_item FROM PUBLIC;
REVOKE ALL ON TABLE public.sales_order FROM PUBLIC;
REVOKE ALL ON TABLE public.order_item FROM PUBLIC;
REVOKE ALL ON TABLE public.inventory_transaction FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.application_user_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.account_user_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.customer_account_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.inventory_item_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.inventory_transaction_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.sales_order_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.order_item_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.application_user TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.account_user TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.customer_account TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.inventory_item TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.sales_order TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.order_item TO migration_owner;
GRANT ALL PRIVILEGES ON TABLE public.inventory_transaction TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_owner;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.application_user TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.account_user TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_account TO application_user;
GRANT SELECT ON TABLE public.inventory_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.sales_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_item TO application_user;
GRANT SELECT, INSERT ON TABLE public.inventory_transaction TO application_user;
GRANT SELECT ON TABLE public.customer_order_summary TO application_user;
GRANT SELECT ON TABLE public.inventory_position_summary TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.application_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.account_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.customer_account_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.sales_order_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.order_item_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE public.inventory_transaction_id_seq TO application_user;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT ON TABLE public.customer_order_summary TO reporting_user;
GRANT SELECT ON TABLE public.inventory_position_summary TO reporting_user;
GRANT SELECT ON TABLE public.account_activity_summary TO reporting_user;
GRANT SELECT ON TABLE public.customer_account TO reporting_user;
GRANT SELECT ON TABLE public.inventory_item TO reporting_user;
GRANT SELECT ON TABLE public.sales_order TO reporting_user;
GRANT SELECT ON TABLE public.order_item TO reporting_user;

GRANT application_user TO migration_owner;
GRANT reporting_user TO migration_owner;