DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;

DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code character varying(30) NOT NULL UNIQUE,
    warehouse_name character varying(160) NOT NULL,
    street_address character varying(240) NOT NULL,
    city character varying(120) NOT NULL,
    region_code character varying(40) NOT NULL,
    postal_code character varying(24) NOT NULL,
    country_code character(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    customer_number character varying(40) NOT NULL UNIQUE,
    legal_name character varying(220) NOT NULL,
    display_name character varying(160) NOT NULL,
    email_address character varying(320) NOT NULL UNIQUE,
    telephone_number character varying(48),
    tax_identifier character varying(80),
    preferred_currency character(3) NOT NULL DEFAULT 'USD',
    account_status character varying(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type character varying(24) NOT NULL,
    recipient_name character varying(180) NOT NULL,
    street_address_1 character varying(240) NOT NULL,
    street_address_2 character varying(240),
    city character varying(120) NOT NULL,
    region_code character varying(40),
    postal_code character varying(24) NOT NULL,
    country_code character(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_customer_type_unique
        UNIQUE (customer_id, address_type, address_id)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku character varying(80) NOT NULL UNIQUE,
    product_name character varying(220) NOT NULL,
    product_description text,
    product_category character varying(100) NOT NULL,
    unit_of_measure character varying(24) NOT NULL DEFAULT 'each',
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    taxable boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT product_sku_nonempty
        CHECK (length(btrim(sku)) > 0),
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE product_price (
    product_price_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    currency_code character(3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    minimum_quantity integer NOT NULL DEFAULT 1,
    effective_from timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_price_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),
    CONSTRAINT product_price_amount_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_price_quantity_positive
        CHECK (minimum_quantity > 0),
    CONSTRAINT product_price_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_price_period_valid
        CHECK (
            effective_until IS NULL
            OR effective_until > effective_from
        ),
    CONSTRAINT product_price_lookup_unique
        UNIQUE (
            product_id,
            currency_code,
            minimum_quantity,
            effective_from
        )
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    invoice_number character varying(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    invoice_status character varying(24) NOT NULL DEFAULT 'draft',
    currency_code character(3) NOT NULL DEFAULT 'USD',
    issued_at timestamp with time zone,
    due_at timestamp with time zone,
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT invoice_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address(address_id),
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
    CONSTRAINT invoice_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoice_total_consistent
        CHECK (
            total_amount = subtotal_amount + tax_amount - discount_amount
            OR invoice_status = 'void'
        ),
    CONSTRAINT invoice_due_after_issue
        CHECK (
            due_at IS NULL
            OR issued_at IS NULL
            OR due_at >= issued_at
        )
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description character varying(240) NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_total numeric(16,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice(invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),
    CONSTRAINT invoice_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT invoice_line_invoice_number_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    shipment_number character varying(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    shipment_status character varying(24) NOT NULL DEFAULT 'pending',
    carrier_name character varying(120),
    tracking_number character varying(120),
    shipping_address_id bigint NOT NULL,
    scheduled_at timestamp with time zone,
    dispatched_at timestamp with time zone,
    delivered_at timestamp with time zone,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse(warehouse_id),
    CONSTRAINT shipment_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address(address_id),
    CONSTRAINT shipment_status_valid
        CHECK (
            shipment_status IN (
                'pending',
                'packed',
                'dispatched',
                'delivered',
                'cancelled'
            )
        ),
    CONSTRAINT shipment_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_sequence
        CHECK (
            dispatched_at IS NULL
            OR scheduled_at IS NULL
            OR dispatched_at >= scheduled_at
        ),
    CONSTRAINT shipment_completion_sequence
        CHECK (
            delivered_at IS NULL
            OR dispatched_at IS NULL
            OR delivered_at >= dispatched_at
        )
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(14,3) NOT NULL,
    picked_quantity numeric(14,3) NOT NULL DEFAULT 0,
    packed_quantity numeric(14,3) NOT NULL DEFAULT 0,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment(shipment_id),
    CONSTRAINT shipment_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),
    CONSTRAINT shipment_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_picked_valid
        CHECK (
            picked_quantity >= 0
            AND picked_quantity <= quantity
        ),
    CONSTRAINT shipment_item_packed_valid
        CHECK (
            packed_quantity >= 0
            AND packed_quantity <= picked_quantity
        ),
    CONSTRAINT shipment_item_product_unique
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name character varying(160) NOT NULL,
    actor_role character varying(80),
    action_name character varying(80) NOT NULL,
    entity_name character varying(80) NOT NULL,
    entity_identifier character varying(160),
    request_identifier character varying(120),
    source_address character varying(120),
    event_details text,
    severity character varying(16) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_event_severity_valid
        CHECK (
            severity IN (
                'debug',
                'info',
                'warning',
                'error',
                'critical'
            )
        ),
    CONSTRAINT audit_event_action_nonempty
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_event_entity_nonempty
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_category_active_idx
    ON product (product_category, active, product_name);

CREATE INDEX product_price_current_idx
    ON product_price (product_id, currency_code, effective_from DESC);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status, due_at);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX shipment_customer_status_idx
    ON shipment (customer_id, shipment_status, scheduled_at);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status, scheduled_at);

CREATE INDEX shipment_item_product_idx
    ON shipment_item (product_id, shipment_id);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp DESC);

CREATE INDEX audit_event_actor_time_idx
    ON audit_event (actor_name, event_timestamp DESC);

REVOKE ALL ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_price,
    invoice,
    invoice_line,
    shipment,
    shipment_item,
    audit_event
FROM PUBLIC;

REVOKE ALL ON SEQUENCE
    warehouse_warehouse_id_seq,
    customer_customer_id_seq,
    customer_address_address_id_seq,
    product_product_id_seq,
    product_price_product_price_id_seq,
    invoice_invoice_id_seq,
    invoice_line_invoice_line_id_seq,
    shipment_shipment_id_seq,
    shipment_item_shipment_item_id_seq,
    audit_event_audit_event_id_seq
FROM PUBLIC;

GRANT USAGE ON SCHEMA public
TO app_owner, app_writer, app_reader, app_auditor;

GRANT ALL PRIVILEGES ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_price,
    invoice,
    invoice_line,
    shipment,
    shipment_item,
    audit_event
TO app_owner;

GRANT ALL PRIVILEGES ON SEQUENCE
    warehouse_warehouse_id_seq,
    customer_customer_id_seq,
    customer_address_address_id_seq,
    product_product_id_seq,
    product_price_product_price_id_seq,
    invoice_invoice_id_seq,
    invoice_line_invoice_line_id_seq,
    shipment_shipment_id_seq,
    shipment_item_shipment_item_id_seq,
    audit_event_audit_event_id_seq
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    customer,
    customer_address,
    product,
    product_price,
    invoice,
    invoice_line,
    shipment,
    shipment_item
TO app_writer;

GRANT SELECT, INSERT ON TABLE audit_event
TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE
    customer_customer_id_seq,
    customer_address_address_id_seq,
    product_product_id_seq,
    product_price_product_price_id_seq,
    invoice_invoice_id_seq,
    invoice_line_invoice_line_id_seq,
    shipment_shipment_id_seq,
    shipment_item_shipment_item_id_seq,
    audit_event_audit_event_id_seq
TO app_writer;

GRANT SELECT ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_price,
    invoice,
    invoice_line,
    shipment,
    shipment_item
TO app_reader;

GRANT SELECT ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_price,
    invoice,
    invoice_line,
    shipment,
    shipment_item,
    audit_event
TO app_auditor;

GRANT SELECT ON TABLE audit_event
TO app_reader;

GRANT INSERT ON TABLE audit_event
TO app_auditor;

GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq
TO app_auditor;

ALTER TABLE warehouse OWNER TO app_owner;
ALTER TABLE customer OWNER TO app_owner;
ALTER TABLE customer_address OWNER TO app_owner;
ALTER TABLE product OWNER TO app_owner;
ALTER TABLE product_price OWNER TO app_owner;
ALTER TABLE invoice OWNER TO app_owner;
ALTER TABLE invoice_line OWNER TO app_owner;
ALTER TABLE shipment OWNER TO app_owner;
ALTER TABLE shipment_item OWNER TO app_owner;
ALTER TABLE audit_event OWNER TO app_owner;