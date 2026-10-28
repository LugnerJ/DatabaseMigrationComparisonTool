DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_product_catalog;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS app_setting;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;
CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customer
(
    customer_id bigint PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    full_name varchar(200) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended'))
);
CREATE TABLE customer_address
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other'))
);
CREATE TABLE product
(
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_stock_quantity_valid
        CHECK (stock_quantity >= 0),
    CONSTRAINT product_reorder_level_valid
        CHECK (reorder_level >= 0)
);
CREATE TABLE tag
(
    tag_id bigint PRIMARY KEY,
    tag_name varchar(100) NOT NULL UNIQUE,
    tag_description varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE product_tag
(
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(200) NOT NULL,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tag_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT product_tag_tag_fk
        FOREIGN KEY (tag_id) REFERENCES tag(tag_id)
);
CREATE TABLE customer_order
(
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_valid
        CHECK (
            subtotal >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);
CREATE TABLE order_item
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_line_total_valid
        CHECK (line_total >= 0)
);
CREATE TABLE payment_transaction
(
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    payment_method varchar(40) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    failure_reason varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('authorized', 'captured', 'refunded', 'failed', 'voided')),
    CONSTRAINT payment_amount_valid
        CHECK (amount >= 0)
);
CREATE TABLE shipment
(
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    carrier_name varchar(100),
    tracking_number varchar(160) UNIQUE,
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id),
    CONSTRAINT shipment_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address(address_id),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned'))
);
CREATE TABLE shipment_item
(
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id),
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_item(order_item_id),
    CONSTRAINT shipment_item_quantity_valid
        CHECK (quantity > 0)
);
CREATE TABLE app_setting
(
    setting_key varchar(160) PRIMARY KEY,
    setting_value text NOT NULL,
    environment_name varchar(40) NOT NULL DEFAULT 'production',
    is_secret boolean NOT NULL DEFAULT false,
    description varchar(500),
    updated_by varchar(200) NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_event
(
    audit_event_id bigint PRIMARY KEY,
    actor_identifier varchar(200) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(160),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip varchar(45),
    request_identifier varchar(160)
);
CREATE INDEX customer_status_created_idx
    ON customer (status, created_at);
CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);
CREATE INDEX product_active_name_idx
    ON product (is_active, product_name);
CREATE INDEX product_tag_tag_product_idx
    ON product_tag (tag_id, product_id);
CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at);
CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at);
CREATE INDEX order_item_order_product_idx
    ON order_item (order_id, product_id);
CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status);
CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);
CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, occurred_at);
CREATE VIEW active_product_catalog AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.description,
    p.unit_price,
    p.currency_code,
    p.stock_quantity,
    COALESCE(
        string_agg(
            t.tag_name,
            ', '
            ORDER BY t.tag_name
        ),
        ''
    ) AS tags
FROM product AS p
LEFT JOIN product_tag AS pt
    ON pt.product_id = p.product_id
LEFT JOIN tag AS t
    ON t.tag_id = pt.tag_id
WHERE p.is_active = true
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.description,
    p.unit_price,
    p.currency_code,
    p.stock_quantity;
CREATE VIEW customer_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.external_reference,
    c.email,
    c.full_name,
    o.order_status,
    o.currency_code,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    COALESCE(
        SUM(oi.quantity),
        0
    ) AS total_item_quantity,
    COUNT(oi.order_item_id) AS distinct_line_count,
    COUNT(DISTINCT pt.payment_id) AS payment_count,
    COUNT(DISTINCT s.shipment_id) AS shipment_count,
    o.created_at,
    o.updated_at
FROM customer_order AS o
JOIN customer AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = o.order_id
LEFT JOIN payment_transaction AS pt
    ON pt.order_id = o.order_id
LEFT JOIN shipment AS s
    ON s.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.external_reference,
    c.email,
    c.full_name,
    o.order_status,
    o.currency_code,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.created_at,
    o.updated_at;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_user;
GRANT SELECT, INSERT, UPDATE ON product TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tag TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_tag TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON payment_transaction TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO application_user;
GRANT SELECT ON active_product_catalog TO application_user;
GRANT SELECT ON customer_order_summary TO application_user;
GRANT SELECT ON active_product_catalog TO reporting_user;
GRANT SELECT ON customer_order_summary TO reporting_user;
GRANT SELECT ON product, tag, product_tag TO reporting_user;
GRANT SELECT ON customer, customer_address, customer_order, order_item TO reporting_user;
GRANT SELECT ON payment_transaction, shipment, shipment_item TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;
GRANT INSERT ON audit_event TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_setting TO migration_owner;
GRANT ALL PRIVILEGES ON customer, customer_address, product, tag TO migration_owner;
GRANT ALL PRIVILEGES ON product_tag, customer_order, order_item TO migration_owner;
GRANT ALL PRIVILEGES ON payment_transaction, shipment, shipment_item TO migration_owner;
GRANT ALL PRIVILEGES ON app_setting, audit_event TO migration_owner;
GRANT SELECT ON active_product_catalog, customer_order_summary TO migration_owner;