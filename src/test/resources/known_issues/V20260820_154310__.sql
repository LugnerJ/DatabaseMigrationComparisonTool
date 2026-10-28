DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS organizations;
DROP INDEX IF EXISTS idx_audit_events_created_at;
DROP INDEX IF EXISTS idx_payment_transactions_order_id;
DROP INDEX IF EXISTS idx_shipments_order_id;
DROP INDEX IF EXISTS idx_order_items_product_id;
DROP INDEX IF EXISTS idx_orders_customer_created_at;
DROP INDEX IF EXISTS idx_products_category_id;
DROP INDEX IF EXISTS idx_customers_email;
DROP INDEX IF EXISTS idx_warehouses_region_id;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_analyst;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_analyst
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(32) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    tax_identifier varchar(80),
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0)
);

CREATE TABLE regions (
    region_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    region_code varchar(32) NOT NULL,
    region_name varchar(150) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT regions_organization_code_unique
        UNIQUE (organization_id, region_code),
    CONSTRAINT regions_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE warehouses (
    warehouse_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    region_id bigint NOT NULL REFERENCES regions(region_id) ON DELETE RESTRICT,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(180) NOT NULL,
    street_address varchar(250),
    city_name varchar(120),
    postal_code varchar(30),
    capacity_units numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT warehouses_code_unique
        UNIQUE (organization_id, warehouse_code),
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0)
);

CREATE TABLE departments (
    department_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    department_code varchar(40) NOT NULL,
    department_name varchar(160) NOT NULL,
    cost_center varchar(60),
    manager_name varchar(180),
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT departments_code_unique
        UNIQUE (organization_id, department_code)
);

CREATE TABLE employees (
    employee_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    department_id bigint REFERENCES departments(department_id) ON DELETE RESTRICT,
    employee_number varchar(40) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(50),
    employment_status varchar(30) NOT NULL DEFAULT 'active',
    hired_on date NOT NULL DEFAULT current_date,
    salary_amount numeric(14,2),
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT employees_number_unique
        UNIQUE (organization_id, employee_number),
    CONSTRAINT employees_email_unique
        UNIQUE (organization_id, email_address),
    CONSTRAINT employees_status_valid
        CHECK (employment_status IN ('active', 'inactive', 'leave', 'terminated')),
    CONSTRAINT employees_salary_nonnegative
        CHECK (salary_amount IS NULL OR salary_amount >= 0)
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    customer_number varchar(50) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(16,2) NOT NULL DEFAULT 0,
    preferences json,
    registered_at timestamp with time zone NOT NULL DEFAULT now(),
    last_seen_at timestamp with time zone,
    CONSTRAINT customers_number_unique
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_email_unique
        UNIQUE (organization_id, email_address),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'blocked', 'prospect'))
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    street_line_1 varchar(250) NOT NULL,
    street_line_2 varchar(250),
    city_name varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product_categories (
    category_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    parent_category_id bigint REFERENCES product_categories(category_id) ON DELETE RESTRICT,
    category_code varchar(40) NOT NULL,
    category_name varchar(180) NOT NULL,
    description text,
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT product_categories_code_unique
        UNIQUE (organization_id, category_code)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    category_id bigint REFERENCES product_categories(category_id) ON DELETE RESTRICT,
    sku varchar(80) NOT NULL,
    product_name varchar(220) NOT NULL,
    description text,
    unit_price numeric(16,2) NOT NULL,
    cost_price numeric(16,2),
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity numeric(18,3) NOT NULL DEFAULT 0,
    reorder_level numeric(18,3) NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'active',
    specifications json,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0 AND (cost_price IS NULL OR cost_price >= 0)),
    CONSTRAINT products_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0 AND reorder_level >= 0),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('active', 'inactive', 'discontinued', 'draft'))
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    warehouse_id bigint REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT orders_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled'))
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    item_sequence integer NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(16,2) NOT NULL,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_description varchar(300),
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT order_items_sequence_unique
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    warehouse_id bigint REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    tracking_number varchar(120),
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'label_created',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    shipping_address json NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('label_created', 'in_transit', 'delivered', 'exception', 'returned'))
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    transaction_reference varchar(120) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint REFERENCES organizations(organization_id) ON DELETE CASCADE,
    employee_id bigint REFERENCES employees(employee_id) ON DELETE RESTRICT,
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(120) NOT NULL,
    event_description text NOT NULL,
    event_payload json,
    source_ip varchar(64),
    created_at timestamp with time zone NOT NULL DEFAULT now()
);

CREATE INDEX idx_audit_events_created_at
    ON audit_events (created_at DESC);

CREATE INDEX idx_payment_transactions_order_id
    ON payment_transactions (order_id, processed_at DESC);

CREATE INDEX idx_shipments_order_id
    ON shipments (order_id, shipment_status);

CREATE INDEX idx_order_items_product_id
    ON order_items (product_id);

CREATE INDEX idx_orders_customer_created_at
    ON orders (customer_id, created_at DESC);

CREATE INDEX idx_products_category_id
    ON products (category_id, product_status);

CREATE INDEX idx_customers_email
    ON customers (lower(email_address));

CREATE INDEX idx_warehouses_region_id
    ON warehouses (region_id, active);

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON regions TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO migration_app;

GRANT SELECT ON organizations TO migration_readonly;
GRANT SELECT ON regions TO migration_readonly;
GRANT SELECT ON warehouses TO migration_readonly;
GRANT SELECT ON departments TO migration_readonly;
GRANT SELECT ON employees TO migration_readonly;
GRANT SELECT ON customers TO migration_readonly;
GRANT SELECT ON customer_addresses TO migration_readonly;
GRANT SELECT ON product_categories TO migration_readonly;
GRANT SELECT ON products TO migration_readonly;
GRANT SELECT ON orders TO migration_readonly;
GRANT SELECT ON order_items TO migration_readonly;
GRANT SELECT ON shipments TO migration_readonly;
GRANT SELECT ON payment_transactions TO migration_readonly;
GRANT SELECT ON audit_events TO migration_readonly;

GRANT SELECT ON organizations TO migration_analyst;
GRANT SELECT ON regions TO migration_analyst;
GRANT SELECT ON warehouses TO migration_analyst;
GRANT SELECT ON customers TO migration_analyst;
GRANT SELECT ON products TO migration_analyst;
GRANT SELECT ON orders TO migration_analyst;
GRANT SELECT ON order_items TO migration_analyst;
GRANT SELECT ON shipments TO migration_analyst;
GRANT SELECT ON payment_transactions TO migration_analyst;
GRANT SELECT ON audit_events TO migration_analyst;

REVOKE INSERT, UPDATE, DELETE ON organizations FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON regions FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON warehouses FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON departments FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON employees FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON customers FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON products FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON orders FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON order_items FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON shipments FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON payment_transactions FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM migration_readonly;

COMMENT ON TABLE organizations IS 'Top-level business organizations managed by the migration schema';
COMMENT ON TABLE customers IS 'Customer accounts associated with an organization';
COMMENT ON TABLE orders IS 'Commercial orders and their financial summaries';
COMMENT ON TABLE audit_events IS 'Immutable-style application audit records';