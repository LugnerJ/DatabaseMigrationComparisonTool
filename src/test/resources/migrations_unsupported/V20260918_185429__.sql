DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_status;
DROP VIEW IF EXISTS active_customer_accounts;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS inventory_location;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS address;
DROP TABLE IF EXISTS application_user;
DROP TABLE IF EXISTS organization;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_readonly;
DROP ROLE IF EXISTS application_writer;

CREATE ROLE application_readonly NOLOGIN;
CREATE ROLE application_writer NOLOGIN;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT application_readonly TO reporting_user;
GRANT application_writer TO application_user;

CREATE TABLE organization (
    organization_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    tax_identifier varchar(80),
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format CHECK (organization_code = upper(organization_code)),
    CONSTRAINT organization_name_not_blank CHECK (length(btrim(organization_name)) > 0)
);

CREATE TABLE application_user (
    application_user_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    username varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    password_changed_at timestamp with time zone,
    active boolean NOT NULL DEFAULT true,
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, username),
    UNIQUE (organization_id, email_address),
    CONSTRAINT application_user_username_not_blank CHECK (length(btrim(username)) >= 3),
    CONSTRAINT application_user_email_format CHECK (position('@' in email_address) > 1)
);

CREATE TABLE address (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    address_type varchar(30) NOT NULL DEFAULT 'shipping',
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_country_code_format CHECK (country_code = upper(country_code)),
    CONSTRAINT address_type_allowed CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT address_line_1_not_blank CHECK (length(btrim(address_line_1)) > 0)
);

CREATE TABLE customer_account (
    customer_account_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    primary_address_id bigint REFERENCES address (address_id) ON DELETE RESTRICT,
    account_number varchar(50) NOT NULL,
    customer_name varchar(240) NOT NULL,
    email_address varchar(320),
    phone_number varchar(50),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    risk_rating varchar(20) NOT NULL DEFAULT 'standard',
    opened_at date NOT NULL DEFAULT CURRENT_DATE,
    closed_at date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, account_number),
    CONSTRAINT customer_account_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customer_account_status_allowed CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    CONSTRAINT customer_account_risk_allowed CHECK (risk_rating IN ('low', 'standard', 'elevated', 'high')),
    CONSTRAINT customer_account_dates_valid CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

CREATE TABLE inventory_location (
    inventory_location_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    location_code varchar(40) NOT NULL,
    location_name varchar(160) NOT NULL,
    address_id bigint REFERENCES address (address_id) ON DELETE RESTRICT,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, location_code),
    CONSTRAINT inventory_location_code_format CHECK (location_code = upper(location_code))
);

CREATE TABLE product (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_of_measure varchar(20) NOT NULL DEFAULT 'each',
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0,
    reorder_level numeric(18,3) NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_reorder_level_nonnegative CHECK (reorder_level >= 0),
    CONSTRAINT product_name_not_blank CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE customer_order (
    customer_order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    customer_account_id bigint NOT NULL REFERENCES customer_account (customer_account_id) ON DELETE RESTRICT,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    ordered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    requested_delivery_date date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_by bigint REFERENCES application_user (application_user_id) ON DELETE RESTRICT,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, order_number),
    CONSTRAINT customer_order_status_allowed CHECK (order_status IN ('draft', 'submitted', 'approved', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_nonnegative CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND shipping_amount >= 0 AND total_amount >= 0),
    CONSTRAINT customer_order_total_consistent CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount),
    CONSTRAINT customer_order_currency_format CHECK (currency_code = upper(currency_code))
);

CREATE TABLE order_item (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_order_id bigint NOT NULL REFERENCES customer_order (customer_order_id) ON DELETE RESTRICT,
    product_id bigint NOT NULL REFERENCES product (product_id) ON DELETE RESTRICT,
    line_number integer NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_order_id, line_number),
    CONSTRAINT order_item_line_number_positive CHECK (line_number > 0),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT order_item_total_consistent CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE shipment (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    customer_order_id bigint NOT NULL REFERENCES customer_order (customer_order_id) ON DELETE RESTRICT,
    inventory_location_id bigint NOT NULL REFERENCES inventory_location (inventory_location_id) ON DELETE RESTRICT,
    shipment_number varchar(60) NOT NULL,
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    tracking_number varchar(160),
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    shipping_address_id bigint REFERENCES address (address_id) ON DELETE RESTRICT,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, shipment_number),
    CONSTRAINT shipment_status_allowed CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_delivery_dates_valid CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment (shipment_id) ON DELETE RESTRICT,
    order_item_id bigint NOT NULL REFERENCES order_item (order_item_id) ON DELETE RESTRICT,
    quantity numeric(18,3) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_positive CHECK (quantity > 0)
);

CREATE TABLE payment_transaction (
    payment_transaction_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE RESTRICT,
    customer_account_id bigint NOT NULL REFERENCES customer_account (customer_account_id) ON DELETE RESTRICT,
    customer_order_id bigint REFERENCES customer_order (customer_order_id) ON DELETE RESTRICT,
    transaction_reference varchar(120) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamp with time zone,
    processor_message text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, transaction_reference),
    CONSTRAINT payment_transaction_type_allowed CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'chargeback', 'adjustment')),
    CONSTRAINT payment_transaction_status_allowed CHECK (transaction_status IN ('pending', 'approved', 'declined', 'settled', 'failed', 'reversed')),
    CONSTRAINT payment_transaction_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_format CHECK (currency_code = upper(currency_code))
);

CREATE TABLE audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id) ON DELETE RESTRICT,
    application_user_id bigint REFERENCES application_user (application_user_id) ON DELETE RESTRICT,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    event_message text NOT NULL,
    event_data json,
    event_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address varchar(64),
    CONSTRAINT audit_event_type_not_blank CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_entity_not_blank CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX customer_account_organization_status_idx
    ON customer_account (organization_id, account_status);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_account_id, order_status);

CREATE INDEX customer_order_ordered_at_idx
    ON customer_order (ordered_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (customer_order_id, shipment_status);

CREATE INDEX payment_transaction_account_date_idx
    ON payment_transaction (customer_account_id, created_at);

CREATE INDEX audit_event_entity_date_idx
    ON audit_event (entity_name, entity_identifier, event_at);

CREATE UNIQUE INDEX customer_account_primary_email_idx
    ON customer_account (organization_id, lower(email_address))
    WHERE email_address IS NOT NULL;

CREATE UNIQUE INDEX address_one_primary_per_organization_idx
    ON address (organization_id)
    WHERE is_primary = true;

CREATE VIEW active_customer_accounts AS
SELECT
    ca.customer_account_id,
    ca.organization_id,
    ca.account_number,
    ca.customer_name,
    ca.email_address,
    ca.credit_limit,
    ca.risk_rating,
    ca.opened_at
FROM customer_account AS ca
WHERE ca.account_status = 'active'
  AND ca.closed_at IS NULL;

CREATE VIEW product_inventory_status AS
SELECT
    p.product_id,
    p.organization_id,
    p.sku,
    p.product_name,
    p.unit_of_measure,
    p.reorder_level,
    COALESCE(SUM(oi.quantity), 0::numeric) AS ordered_quantity,
    COUNT(DISTINCT oi.customer_order_id) AS order_count,
    CASE
        WHEN p.discontinued THEN 'discontinued'
        WHEN COALESCE(SUM(oi.quantity), 0::numeric) = 0 THEN 'no_orders'
        WHEN COALESCE(SUM(oi.quantity), 0::numeric) <= p.reorder_level THEN 'reorder_required'
        ELSE 'sufficient_activity'
    END AS inventory_status
FROM product AS p
LEFT JOIN order_item AS oi
    ON oi.product_id = p.product_id
LEFT JOIN customer_order AS co
    ON co.customer_order_id = oi.customer_order_id
   AND co.order_status NOT IN ('cancelled', 'draft')
GROUP BY
    p.product_id,
    p.organization_id,
    p.sku,
    p.product_name,
    p.unit_of_measure,
    p.reorder_level,
    p.discontinued;

CREATE VIEW customer_order_summary AS
SELECT
    co.customer_order_id,
    co.organization_id,
    co.order_number,
    ca.account_number,
    ca.customer_name,
    co.order_status,
    co.currency_code,
    co.ordered_at,
    COUNT(oi.order_item_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0::numeric) AS total_quantity,
    co.subtotal_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount,
    COUNT(DISTINCT s.shipment_id) AS shipment_count,
    COALESCE(SUM(
        CASE
            WHEN pt.transaction_status IN ('approved', 'settled') THEN pt.amount
            ELSE 0::numeric
        END
    ), 0::numeric) AS paid_amount
FROM customer_order AS co
JOIN customer_account AS ca
    ON ca.customer_account_id = co.customer_account_id
LEFT JOIN order_item AS oi
    ON oi.customer_order_id = co.customer_order_id
LEFT JOIN shipment AS s
    ON s.customer_order_id = co.customer_order_id
LEFT JOIN payment_transaction AS pt
    ON pt.customer_order_id = co.customer_order_id
GROUP BY
    co.customer_order_id,
    co.organization_id,
    co.order_number,
    ca.account_number,
    ca.customer_name,
    co.order_status,
    co.currency_code,
    co.ordered_at,
    co.subtotal_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_readonly;
GRANT USAGE ON SCHEMA public TO application_writer;

GRANT SELECT ON organization TO application_readonly;
GRANT SELECT ON application_user TO application_readonly;
GRANT SELECT ON address TO application_readonly;
GRANT SELECT ON customer_account TO application_readonly;
GRANT SELECT ON inventory_location TO application_readonly;
GRANT SELECT ON product TO application_readonly;
GRANT SELECT ON customer_order TO application_readonly;
GRANT SELECT ON order_item TO application_readonly;
GRANT SELECT ON shipment TO application_readonly;
GRANT SELECT ON shipment_item TO application_readonly;
GRANT SELECT ON payment_transaction TO application_readonly;
GRANT SELECT ON audit_event TO application_readonly;
GRANT SELECT ON active_customer_accounts TO application_readonly;
GRANT SELECT ON product_inventory_status TO application_readonly;
GRANT SELECT ON customer_order_summary TO application_readonly;

GRANT SELECT, INSERT, UPDATE ON organization TO application_writer;
GRANT SELECT, INSERT, UPDATE ON application_user TO application_writer;
GRANT SELECT, INSERT, UPDATE ON address TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_account TO application_writer;
GRANT SELECT, INSERT, UPDATE ON inventory_location TO application_writer;
GRANT SELECT, INSERT, UPDATE ON product TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_order TO application_writer;
GRANT SELECT, INSERT, UPDATE ON order_item TO application_writer;
GRANT SELECT, INSERT, UPDATE ON shipment TO application_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO application_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transaction TO application_writer;
GRANT SELECT, INSERT ON audit_event TO application_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON organization TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_user TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON address TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_account TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_location TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_item TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_event TO application_user;
GRANT SELECT ON active_customer_accounts TO application_user;
GRANT SELECT ON product_inventory_status TO application_user;
GRANT SELECT ON customer_order_summary TO application_user;