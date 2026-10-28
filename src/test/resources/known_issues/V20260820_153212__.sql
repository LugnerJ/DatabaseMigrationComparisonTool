DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

DROP INDEX IF EXISTS idx_audit_events_actor_created;
DROP INDEX IF EXISTS idx_audit_events_resource_created;
DROP INDEX IF EXISTS idx_order_items_product_id;
DROP INDEX IF EXISTS idx_orders_customer_created;
DROP INDEX IF EXISTS idx_orders_status_created;
DROP INDEX IF EXISTS idx_products_category_active;
DROP INDEX IF EXISTS idx_customers_email;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id bigserial PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    budget numeric(14,2) NOT NULL DEFAULT 0.00,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_budget_nonnegative CHECK (budget >= 0)
);

CREATE TABLE employees (
    employee_id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES departments(department_id),
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    job_title varchar(160) NOT NULL,
    salary numeric(14,2) NOT NULL,
    hired_on date NOT NULL,
    terminated_on date,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employees_salary_positive CHECK (salary > 0),
    CONSTRAINT employees_employment_dates
        CHECK (terminated_on IS NULL OR terminated_on >= hired_on)
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone varchar(40),
    billing_address text,
    shipping_address text,
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_loyalty_points_nonnegative
        CHECK (loyalty_points >= 0)
);

CREATE TABLE categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES categories(category_id),
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_display_order_nonnegative
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    weight_grams integer,
    active boolean NOT NULL DEFAULT true,
    released_at timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT products_inventory_nonnegative CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_weight_positive
        CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_lifecycle_dates
        CHECK (
            discontinued_at IS NULL
            OR released_at IS NULL
            OR discontinued_at >= released_at
        )
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    shipping_address text NOT NULL,
    internal_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_allowed
        CHECK (
            order_status IN (
                'pending',
                'confirmed',
                'processing',
                'shipped',
                'delivered',
                'cancelled',
                'refunded'
            )
        ),
    CONSTRAINT orders_subtotal_nonnegative CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_nonnegative CHECK (total_amount >= 0),
    CONSTRAINT orders_total_reconciles
        CHECK (
            total_amount =
            subtotal + tax_amount + shipping_amount - discount_amount
        ),
    CONSTRAINT orders_fulfillment_after_placement
        CHECK (
            fulfilled_at IS NULL
            OR placed_at IS NULL
            OR fulfilled_at >= placed_at
        ),
    CONSTRAINT orders_cancellation_after_creation
        CHECK (
            cancelled_at IS NULL
            OR cancelled_at >= created_at
        )
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_reconciles
        CHECK (
            line_total =
            quantity * unit_price - discount_amount + tax_amount
        )
);

CREATE TABLE payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processor_name varchar(80),
    processor_transaction_id varchar(160),
    authorized_at timestamptz,
    captured_at timestamptz,
    failed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_method_allowed
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'wallet',
                'cash',
                'credit'
            )
        ),
    CONSTRAINT payments_status_allowed
        CHECK (
            payment_status IN (
                'authorized',
                'captured',
                'failed',
                'refunded',
                'voided'
            )
        ),
    CONSTRAINT payments_amount_positive CHECK (amount > 0),
    CONSTRAINT payments_capture_after_authorization
        CHECK (
            captured_at IS NULL
            OR authorized_at IS NULL
            OR captured_at >= authorized_at
        )
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    actor_employee_id bigint REFERENCES employees(employee_id),
    actor_customer_id bigint REFERENCES customers(customer_id),
    event_type varchar(80) NOT NULL,
    resource_type varchar(80) NOT NULL,
    resource_id varchar(160) NOT NULL,
    event_description text NOT NULL,
    source_ip_text varchar(64),
    request_identifier varchar(160),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_actor_present
        CHECK (
            actor_employee_id IS NOT NULL
            OR actor_customer_id IS NOT NULL
        )
);

CREATE INDEX idx_customers_email
    ON customers (lower(email));

CREATE INDEX idx_products_category_active
    ON products (category_id, active, product_name);

CREATE INDEX idx_orders_customer_created
    ON orders (customer_id, created_at DESC);

CREATE INDEX idx_orders_status_created
    ON orders (order_status, created_at DESC);

CREATE INDEX idx_order_items_product_id
    ON order_items (product_id);

CREATE INDEX idx_audit_events_actor_created
    ON audit_events (actor_employee_id, occurred_at DESC);

CREATE INDEX idx_audit_events_resource_created
    ON audit_events (resource_type, resource_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO application_writer;

GRANT SELECT
    ON departments,
       employees,
       customers,
       categories,
       products,
       orders,
       order_items,
       payments,
       audit_events
    TO reporting_reader;

GRANT SELECT, INSERT, UPDATE
    ON customers,
       orders,
       order_items,
       payments
    TO application_writer;

GRANT SELECT
    ON departments,
       employees,
       categories,
       products,
       audit_events
    TO application_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_writer;

REVOKE INSERT, UPDATE, DELETE
    ON departments,
       employees,
       categories,
       products,
       audit_events
    FROM application_writer;

REVOKE INSERT, UPDATE, DELETE
    ON departments,
       employees,
       customers,
       categories,
       products,
       orders,
       order_items,
       payments,
       audit_events
    FROM reporting_reader;