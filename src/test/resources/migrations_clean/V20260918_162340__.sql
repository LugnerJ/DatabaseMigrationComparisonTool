DROP TABLE IF EXISTS customer_feedback;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS invoice_line_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS migration_read_only;
DROP ROLE IF EXISTS migration_application;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_read_only
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_reporting
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_application
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_points_nonnegative
        CHECK (loyalty_points >= 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    stock_keeping_unit varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    launched_at timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0),
    CONSTRAINT products_threshold_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_dates_consistent
        CHECK (
            discontinued_at IS NULL
            OR launched_at IS NULL
            OR discontinued_at >= launched_at
        )
);

CREATE TABLE customer_orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    billing_address text NOT NULL,
    shipping_address text NOT NULL,
    subtotal_amount numeric(14, 2) NOT NULL DEFAULT 0,
    tax_amount numeric(14, 2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14, 2) NOT NULL DEFAULT 0,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0,
    total_amount numeric(14, 2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    CONSTRAINT customer_orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_orders_status_valid
        CHECK (
            order_status IN (
                'pending',
                'paid',
                'processing',
                'shipped',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT customer_orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0,
    line_total numeric(14, 2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_unique_product_per_order
        UNIQUE (order_id, product_id)
);

CREATE TABLE product_reviews (
    review_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_id bigint,
    rating smallint NOT NULL,
    review_title varchar(200),
    review_text text,
    moderation_status varchar(30) NOT NULL DEFAULT 'pending',
    helpful_votes integer NOT NULL DEFAULT 0,
    submitted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    moderated_at timestamptz,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT product_reviews_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT product_reviews_rating_valid
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_votes_nonnegative
        CHECK (helpful_votes >= 0),
    CONSTRAINT product_reviews_status_valid
        CHECK (
            moderation_status IN (
                'pending',
                'approved',
                'rejected',
                'removed'
            )
        ),
    CONSTRAINT product_reviews_customer_product_unique
        UNIQUE (customer_id, product_id)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    order_id bigint NOT NULL UNIQUE,
    invoice_number varchar(100) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'issued',
    issued_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at timestamptz NOT NULL,
    paid_at timestamptz,
    subtotal_amount numeric(14, 2) NOT NULL,
    tax_amount numeric(14, 2) NOT NULL,
    total_amount numeric(14, 2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_notes text,
    CONSTRAINT invoices_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT invoices_status_valid
        CHECK (
            invoice_status IN (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void',
                'overdue'
            )
        ),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_at >= issued_at)
);

CREATE TABLE invoice_line_items (
    invoice_line_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    description varchar(500) NOT NULL,
    quantity numeric(14, 3) NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    tax_amount numeric(14, 2) NOT NULL DEFAULT 0,
    line_total numeric(14, 2) NOT NULL,
    CONSTRAINT invoice_line_items_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_line_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT invoice_line_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_items_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE shipment_tracking (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    carrier_name varchar(120) NOT NULL,
    tracking_number varchar(180) NOT NULL UNIQUE,
    shipment_status varchar(40) NOT NULL DEFAULT 'label_created',
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    destination_country char(2) NOT NULL,
    destination_postal_code varchar(30) NOT NULL,
    CONSTRAINT shipment_tracking_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT shipment_tracking_status_valid
        CHECK (
            shipment_status IN (
                'label_created',
                'in_transit',
                'out_for_delivery',
                'delivered',
                'exception',
                'returned'
            )
        ),
    CONSTRAINT shipment_tracking_delivery_dates_valid
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE customer_feedback (
    feedback_id bigint PRIMARY KEY,
    customer_id bigint,
    order_id bigint,
    feedback_category varchar(80) NOT NULL,
    feedback_message text NOT NULL,
    severity varchar(20) NOT NULL DEFAULT 'normal',
    resolution_status varchar(30) NOT NULL DEFAULT 'open',
    assigned_team varchar(100),
    received_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at timestamptz,
    CONSTRAINT customer_feedback_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_feedback_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT customer_feedback_severity_valid
        CHECK (severity IN ('low', 'normal', 'high', 'critical')),
    CONSTRAINT customer_feedback_status_valid
        CHECK (
            resolution_status IN (
                'open',
                'investigating',
                'resolved',
                'closed'
            )
        ),
    CONSTRAINT customer_feedback_resolution_date_valid
        CHECK (
            resolved_at IS NULL
            OR resolved_at >= received_at
        )
);

CREATE INDEX customers_last_name_index
    ON customers (last_name, first_name);

CREATE INDEX products_category_active_index
    ON products (category_name, is_active);

CREATE INDEX customer_orders_customer_date_index
    ON customer_orders (customer_id, placed_at DESC);

CREATE INDEX customer_orders_status_date_index
    ON customer_orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_index
    ON order_items (product_id);

CREATE INDEX product_reviews_product_status_index
    ON product_reviews (product_id, moderation_status);

CREATE INDEX invoices_status_due_date_index
    ON invoices (invoice_status, due_at);

CREATE INDEX shipment_tracking_order_status_index
    ON shipment_tracking (order_id, shipment_status);

CREATE INDEX customer_feedback_status_received_index
    ON customer_feedback (resolution_status, received_at);

GRANT SELECT ON customers,
    products,
    customer_orders,
    order_items,
    product_reviews,
    invoices,
    invoice_line_items,
    shipment_tracking,
    customer_feedback
TO migration_read_only;

GRANT SELECT ON customers,
    products,
    customer_orders,
    order_items,
    product_reviews,
    invoices,
    invoice_line_items,
    shipment_tracking,
    customer_feedback
TO migration_reporting;

GRANT SELECT, INSERT, UPDATE ON customers,
    products,
    customer_orders,
    order_items,
    product_reviews,
    invoices,
    invoice_line_items,
    shipment_tracking,
    customer_feedback
TO migration_application;

GRANT DELETE ON customer_feedback,
    product_reviews,
    order_items
TO migration_application;

GRANT USAGE ON SCHEMA public TO migration_read_only;
GRANT USAGE ON SCHEMA public TO migration_reporting;
GRANT USAGE ON SCHEMA public TO migration_application;

GRANT migration_read_only TO migration_reporting;
GRANT migration_read_only TO migration_application;

REVOKE TRUNCATE ON customers,
    products,
    customer_orders,
    order_items,
    product_reviews,
    invoices,
    invoice_line_items,
    shipment_tracking,
    customer_feedback
FROM migration_application;

REVOKE CREATE ON SCHEMA public FROM migration_read_only;
REVOKE CREATE ON SCHEMA public FROM migration_reporting;
REVOKE CREATE ON SCHEMA public FROM migration_application;