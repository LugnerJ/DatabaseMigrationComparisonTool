DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;

CREATE USER migration_app_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER migration_app_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE USER migration_app_reader
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    LOGIN;

CREATE TABLE application_setting (
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(150) NOT NULL UNIQUE,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_secret BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_not_blank
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_value_not_blank
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference UUID NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_email_not_blank
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customer_name_not_blank
        CHECK (
            length(btrim(first_name)) > 0
            AND length(btrim(last_name)) > 0
        ),
    CONSTRAINT customer_status_valid
        CHECK (
            customer_status IN (
                'active',
                'inactive',
                'suspended',
                'archived'
            )
        )
);

CREATE TABLE address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL DEFAULT 'shipping',
    recipient_name VARCHAR(240) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT address_type_valid
        CHECK (
            address_type IN (
                'billing',
                'shipping',
                'business',
                'other'
            )
        ),
    CONSTRAINT address_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT address_required_text_valid
        CHECK (
            length(btrim(recipient_name)) > 0
            AND length(btrim(address_line_1)) > 0
            AND length(btrim(city)) > 0
            AND length(btrim(postal_code)) > 0
        )
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(40) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_id BIGINT,
    capacity_units INTEGER NOT NULL DEFAULT 0,
    warehouse_status VARCHAR(30) NOT NULL DEFAULT 'operational',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_address_fk
        FOREIGN KEY (address_id)
        REFERENCES address(address_id),
    CONSTRAINT warehouse_capacity_valid
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_status_valid
        CHECK (
            warehouse_status IN (
                'operational',
                'maintenance',
                'closed'
            )
        ),
    CONSTRAINT warehouse_name_not_blank
        CHECK (length(btrim(warehouse_name)) > 0)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    product_status VARCHAR(30) NOT NULL DEFAULT 'active',
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_status_valid
        CHECK (
            product_status IN (
                'active',
                'inactive',
                'discontinued'
            )
        ),
    CONSTRAINT product_name_not_blank
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES address(address_id),
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES address(address_id),
    CONSTRAINT customer_order_status_valid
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
    CONSTRAINT customer_order_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_prices_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_item_line_total_valid
        CHECK (
            line_total = ((quantity * unit_price) - discount_amount)
        )
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(120),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse(warehouse_id),
    CONSTRAINT shipment_status_valid
        CHECK (
            shipment_status IN (
                'pending',
                'packed',
                'shipped',
                'in_transit',
                'delivered',
                'returned'
            )
        ),
    CONSTRAINT shipment_delivery_dates_valid
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_item (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment(shipment_id),
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES order_item(order_item_id),
    CONSTRAINT shipment_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique_assignment
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    provider_response JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT payment_method_valid
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'wallet',
                'cash',
                'other'
            )
        ),
    CONSTRAINT payment_status_valid
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'captured',
                'failed',
                'refunded'
            )
        ),
    CONSTRAINT payment_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ NOT NULL,
    paid_at TIMESTAMPTZ,
    subtotal_amount NUMERIC(14,2) NOT NULL,
    tax_amount NUMERIC(14,2) NOT NULL,
    total_amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    CONSTRAINT invoice_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT invoice_status_valid
        CHECK (
            invoice_status IN (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void'
            )
        ),
    CONSTRAINT invoice_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoice_due_date_valid
        CHECK (due_at >= issued_at),
    CONSTRAINT invoice_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice_line (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    description VARCHAR(300) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL DEFAULT 1,
    unit_price NUMERIC(14,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice(invoice_id),
    CONSTRAINT invoice_line_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_amounts_valid
        CHECK (
            unit_price >= 0
            AND line_total >= 0
        ),
    CONSTRAINT invoice_line_description_not_blank
        CHECK (length(btrim(description)) > 0)
);

CREATE TABLE notification (
    notification_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    notification_type VARCHAR(40) NOT NULL,
    subject VARCHAR(240) NOT NULL,
    message TEXT NOT NULL,
    notification_status VARCHAR(30) NOT NULL DEFAULT 'queued',
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT notification_status_valid
        CHECK (
            notification_status IN (
                'queued',
                'processing',
                'sent',
                'failed',
                'cancelled'
            )
        ),
    CONSTRAINT notification_content_valid
        CHECK (
            length(btrim(subject)) > 0
            AND length(btrim(message)) > 0
        )
);

CREATE TABLE notification_delivery (
    delivery_id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL,
    delivery_channel VARCHAR(30) NOT NULL,
    destination VARCHAR(320) NOT NULL,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    delivered_at TIMESTAMPTZ,
    failure_reason TEXT,
    CONSTRAINT notification_delivery_notification_fk
        FOREIGN KEY (notification_id)
        REFERENCES notification(notification_id),
    CONSTRAINT notification_delivery_channel_valid
        CHECK (
            delivery_channel IN (
                'email',
                'sms',
                'push',
                'webhook'
            )
        ),
    CONSTRAINT notification_delivery_attempts_valid
        CHECK (attempt_count >= 0),
    CONSTRAINT notification_delivery_destination_not_blank
        CHECK (length(btrim(destination)) > 0)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_identifier VARCHAR(160) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(120),
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_actor_not_blank
        CHECK (length(btrim(actor_identifier)) > 0),
    CONSTRAINT audit_event_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_entity_not_blank
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));

CREATE INDEX address_customer_type_idx
    ON address (customer_id, address_type);

CREATE INDEX product_status_name_idx
    ON product (product_status, product_name);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (
        customer_id,
        order_status,
        created_at DESC
    );

CREATE INDEX order_item_order_idx
    ON order_item (order_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_order_status_idx
    ON payment (order_id, payment_status);

CREATE INDEX notification_queue_idx
    ON notification (
        notification_status,
        scheduled_at
    );

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (
        entity_name,
        entity_identifier,
        occurred_at DESC
    );

GRANT USAGE ON SCHEMA public
    TO migration_app_reader;

GRANT USAGE ON SCHEMA public
    TO migration_app_writer;

GRANT SELECT ON
    application_setting,
    customer,
    address,
    warehouse,
    product,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    payment,
    invoice,
    invoice_line,
    notification,
    notification_delivery,
    audit_event
TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON
    customer,
    address,
    customer_order,
    order_item,
    payment,
    notification
TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    application_setting,
    warehouse,
    product,
    shipment,
    shipment_item,
    invoice,
    invoice_line,
    notification_delivery,
    audit_event
TO migration_app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
    TO migration_app_writer;

GRANT ALL PRIVILEGES ON
    application_setting,
    customer,
    address,
    warehouse,
    product,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    payment,
    invoice,
    invoice_line,
    notification,
    notification_delivery,
    audit_event
TO migration_app_owner;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public
    TO migration_app_owner;

REVOKE INSERT, UPDATE, DELETE
    ON audit_event
    FROM migration_app_reader;

REVOKE INSERT, UPDATE, DELETE
    ON customer
    FROM migration_app_reader;

REVOKE INSERT, UPDATE, DELETE
    ON product
    FROM migration_app_reader;