DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_subscription_summary;
DROP VIEW IF EXISTS monthly_revenue_summary;

DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_subscriptions;
DROP TABLE IF EXISTS subscription_plans;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS audit_events;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_owner;

CREATE USER application_owner
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE USER application_writer
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE USER reporting_reader
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
LOGIN;

CREATE TABLE audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_uuid UUID NOT NULL,
    actor_identifier VARCHAR(255),
    event_category VARCHAR(100) NOT NULL,
    event_action VARCHAR(100) NOT NULL,
    target_entity VARCHAR(150),
    target_identifier VARCHAR(255),
    event_payload JSONB,
    source_ip_address VARCHAR(64),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_event_uuid_unique UNIQUE (event_uuid),
    CONSTRAINT audit_events_category_nonempty
        CHECK (length(trim(event_category)) > 0),
    CONSTRAINT audit_events_action_nonempty
        CHECK (length(trim(event_action)) > 0)
);

CREATE TABLE user_accounts
(
    user_account_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(150) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    preferred_timezone VARCHAR(80) NOT NULL DEFAULT 'UTC',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_accounts_external_reference_unique
        UNIQUE (external_reference),
    CONSTRAINT user_accounts_status_valid
        CHECK (account_status IN ('active', 'inactive', 'locked', 'pending')),
    CONSTRAINT user_accounts_email_nonempty
        CHECK (length(trim(email_address)) > 3)
);

CREATE UNIQUE INDEX user_accounts_email_lower_unique_idx
    ON user_accounts (lower(email_address));

CREATE TABLE subscription_plans
(
    subscription_plan_id BIGSERIAL PRIMARY KEY,
    plan_code VARCHAR(50) NOT NULL,
    plan_name VARCHAR(150) NOT NULL,
    plan_description TEXT,
    monthly_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    annual_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    billing_currency CHAR(3) NOT NULL DEFAULT 'USD',
    trial_period_days INTEGER NOT NULL DEFAULT 0,
    maximum_users INTEGER NOT NULL DEFAULT 1,
    is_public BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscription_plans_code_unique
        UNIQUE (plan_code),
    CONSTRAINT subscription_plans_monthly_price_valid
        CHECK (monthly_price >= 0),
    CONSTRAINT subscription_plans_annual_price_valid
        CHECK (annual_price >= 0),
    CONSTRAINT subscription_plans_trial_valid
        CHECK (trial_period_days >= 0),
    CONSTRAINT subscription_plans_maximum_users_valid
        CHECK (maximum_users > 0)
);

CREATE TABLE customer_subscriptions
(
    customer_subscription_id BIGSERIAL PRIMARY KEY,
    user_account_id BIGINT NOT NULL,
    subscription_plan_id BIGINT NOT NULL,
    subscription_status VARCHAR(30) NOT NULL DEFAULT 'trialing',
    started_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at TIMESTAMPTZ,
    current_period_start TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    current_period_end TIMESTAMPTZ NOT NULL,
    cancelled_at TIMESTAMPTZ,
    cancellation_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_subscriptions_user_fk
        FOREIGN KEY (user_account_id)
        REFERENCES user_accounts (user_account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_subscriptions_plan_fk
        FOREIGN KEY (subscription_plan_id)
        REFERENCES subscription_plans (subscription_plan_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_subscriptions_status_valid
        CHECK (subscription_status IN
            ('trialing', 'active', 'paused', 'cancelled', 'expired')),
    CONSTRAINT customer_subscriptions_period_valid
        CHECK (current_period_end > current_period_start),
    CONSTRAINT customer_subscriptions_trial_valid
        CHECK (trial_ends_at IS NULL OR trial_ends_at >= started_at)
);

CREATE TABLE product_catalog
(
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_catalog_sku_unique
        UNIQUE (product_sku),
    CONSTRAINT product_catalog_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_catalog_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1)
);

CREATE TABLE product_inventory
(
    product_inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    last_restocked_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_inventory_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product_catalog (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_inventory_location_unique
        UNIQUE (product_id, warehouse_code),
    CONSTRAINT product_inventory_on_hand_valid
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT product_inventory_reserved_valid
        CHECK (quantity_reserved >= 0),
    CONSTRAINT product_inventory_reorder_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_inventory_reserved_capacity_valid
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE customer_orders
(
    customer_order_id BIGSERIAL PRIMARY KEY,
    order_reference VARCHAR(100) NOT NULL,
    user_account_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    billing_currency CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_orders_reference_unique
        UNIQUE (order_reference),
    CONSTRAINT customer_orders_user_fk
        FOREIGN KEY (user_account_id)
        REFERENCES user_accounts (user_account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_orders_status_valid
        CHECK (order_status IN
            ('pending', 'paid', 'processing', 'fulfilled', 'cancelled', 'refunded')),
    CONSTRAINT customer_orders_subtotal_valid
        CHECK (subtotal_amount >= 0),
    CONSTRAINT customer_orders_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT customer_orders_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT customer_orders_shipping_valid
        CHECK (shipping_amount >= 0),
    CONSTRAINT customer_orders_total_valid
        CHECK (
            total_amount =
            subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    customer_order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    line_discount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_tax NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (customer_order_id)
        REFERENCES customer_orders (customer_order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product_catalog (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (line_tax >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (
            line_total = (quantity * unit_price) - line_discount + line_tax
        )
);

CREATE TABLE payment_transactions
(
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    customer_order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(150) NOT NULL,
    payment_provider VARCHAR(80) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL DEFAULT 'initiated',
    transaction_amount NUMERIC(14, 2) NOT NULL,
    transaction_currency CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response_code VARCHAR(100),
    provider_response_message TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_reference_unique
        UNIQUE (transaction_reference),
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (customer_order_id)
        REFERENCES customer_orders (customer_order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN
            ('initiated', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (transaction_amount > 0)
);

CREATE INDEX customer_subscriptions_user_status_idx
    ON customer_subscriptions (user_account_id, subscription_status);

CREATE INDEX customer_subscriptions_period_end_idx
    ON customer_subscriptions (current_period_end);

CREATE INDEX product_catalog_category_active_idx
    ON product_catalog (product_category, is_active);

CREATE INDEX product_inventory_warehouse_idx
    ON product_inventory (warehouse_code);

CREATE INDEX customer_orders_user_created_idx
    ON customer_orders (user_account_id, created_at DESC);

CREATE INDEX customer_orders_status_created_idx
    ON customer_orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (customer_order_id, transaction_status);

CREATE INDEX audit_events_target_idx
    ON audit_events (target_entity, target_identifier, occurred_at DESC);

CREATE VIEW active_subscription_summary AS
SELECT
    cs.customer_subscription_id,
    ua.user_account_id,
    ua.email_address,
    ua.display_name,
    sp.plan_code,
    sp.plan_name,
    cs.subscription_status,
    cs.started_at,
    cs.current_period_start,
    cs.current_period_end,
    CASE
        WHEN cs.subscription_status IN ('trialing', 'active')
         AND cs.current_period_end >= CURRENT_TIMESTAMP
        THEN TRUE
        ELSE FALSE
    END AS is_currently_entitled
FROM customer_subscriptions AS cs
JOIN user_accounts AS ua
    ON ua.user_account_id = cs.user_account_id
JOIN subscription_plans AS sp
    ON sp.subscription_plan_id = cs.subscription_plan_id;

CREATE VIEW customer_order_summary AS
SELECT
    co.customer_order_id,
    co.order_reference,
    co.user_account_id,
    ua.email_address,
    ua.display_name,
    co.order_status,
    co.subtotal_amount,
    co.discount_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount,
    co.billing_currency,
    COUNT(oi.order_item_id) AS item_line_count,
    COALESCE(SUM(oi.quantity), 0) AS item_quantity_total,
    co.placed_at,
    co.created_at
FROM customer_orders AS co
JOIN user_accounts AS ua
    ON ua.user_account_id = co.user_account_id
LEFT JOIN order_items AS oi
    ON oi.customer_order_id = co.customer_order_id
GROUP BY
    co.customer_order_id,
    co.order_reference,
    co.user_account_id,
    ua.email_address,
    ua.display_name,
    co.order_status,
    co.subtotal_amount,
    co.discount_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount,
    co.billing_currency,
    co.placed_at,
    co.created_at;

CREATE VIEW monthly_revenue_summary AS
SELECT
    date_trunc('month', co.created_at)::DATE AS revenue_month,
    co.billing_currency,
    COUNT(DISTINCT co.customer_order_id) AS order_count,
    COUNT(DISTINCT co.user_account_id) AS customer_count,
    COALESCE(SUM(co.subtotal_amount), 0.00) AS gross_subtotal,
    COALESCE(SUM(co.discount_amount), 0.00) AS total_discounts,
    COALESCE(SUM(co.tax_amount), 0.00) AS total_tax,
    COALESCE(SUM(co.shipping_amount), 0.00) AS total_shipping,
    COALESCE(SUM(co.total_amount), 0.00) AS total_revenue
FROM customer_orders AS co
WHERE co.order_status IN ('paid', 'processing', 'fulfilled')
GROUP BY
    date_trunc('month', co.created_at)::DATE,
    co.billing_currency;

GRANT USAGE ON SCHEMA public TO application_owner;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public
    TO application_owner;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public
    TO application_owner;

GRANT SELECT, INSERT, UPDATE
    ON user_accounts
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON subscription_plans
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON customer_subscriptions
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON product_catalog
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON product_inventory
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON customer_orders
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON order_items
    TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON payment_transactions
    TO application_writer;

GRANT INSERT
    ON audit_events
    TO application_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_writer;

GRANT SELECT
    ON active_subscription_summary
    TO reporting_reader;

GRANT SELECT
    ON customer_order_summary
    TO reporting_reader;

GRANT SELECT
    ON monthly_revenue_summary
    TO reporting_reader;

GRANT SELECT
    ON product_catalog
    TO reporting_reader;

GRANT SELECT
    ON subscription_plans
    TO reporting_reader;

GRANT SELECT
    ON audit_events
    TO reporting_reader;

REVOKE ALL PRIVILEGES
    ON user_accounts
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON subscription_plans
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON customer_subscriptions
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON product_catalog
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON product_inventory
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON customer_orders
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON order_items
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON payment_transactions
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON audit_events
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON active_subscription_summary
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON customer_order_summary
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON monthly_revenue_summary
    FROM PUBLIC;