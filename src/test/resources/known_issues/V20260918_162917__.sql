DROP INDEX IF EXISTS public.idx_audit_events_actor_time;
DROP INDEX IF EXISTS public.idx_audit_events_entity;
DROP INDEX IF EXISTS public.idx_payment_transactions_customer;
DROP INDEX IF EXISTS public.idx_payment_transactions_order;
DROP INDEX IF EXISTS public.idx_shipment_items_order_item;
DROP INDEX IF EXISTS public.idx_shipments_tracking;
DROP INDEX IF EXISTS public.idx_shipments_order_status;
DROP INDEX IF EXISTS public.idx_order_items_product;
DROP INDEX IF EXISTS public.idx_orders_warehouse_status;
DROP INDEX IF EXISTS public.idx_orders_status_priority;
DROP INDEX IF EXISTS public.idx_orders_customer_created;
DROP INDEX IF EXISTS public.idx_customers_registered_at;
DROP INDEX IF EXISTS public.idx_customers_name;
DROP INDEX IF EXISTS public.idx_products_name;
DROP INDEX IF EXISTS public.idx_products_category_active;
DROP INDEX IF EXISTS public.idx_categories_parent_active;
DROP INDEX IF EXISTS public.idx_warehouses_country_active;
DROP INDEX IF EXISTS public.idx_employees_department_active;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipment_items;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.employees;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS reporting_role;
DROP ROLE IF EXISTS fulfillment_role;
DROP ROLE IF EXISTS application_role;

CREATE ROLE application_role NOLOGIN;
CREATE ROLE fulfillment_role NOLOGIN;
CREATE ROLE reporting_role NOLOGIN;

CREATE USER application_user
WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER fulfillment_user
WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER reporting_user
WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT application_role TO application_user;
GRANT fulfillment_role TO fulfillment_user;
GRANT reporting_role TO reporting_user;

CREATE TABLE public.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    employee_number VARCHAR(32) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    department VARCHAR(120) NOT NULL,
    job_title VARCHAR(160) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    hired_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSON
);

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(32) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    street_address VARCHAR(240) NOT NULL,
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    manager_employee_id BIGINT REFERENCES public.employees(employee_id),
    capacity_units NUMERIC(18,3) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    opened_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES public.categories(category_id),
    category_code VARCHAR(48) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES public.categories(category_id),
    category_label VARCHAR(180) NOT NULL,
    category_path TEXT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (category_id, category_label)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category_id BIGINT NOT NULL REFERENCES public.product_categories(product_category_id),
    unit_price NUMERIC(14,2) NOT NULL,
    unit_cost NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    weight_kg NUMERIC(12,4),
    reorder_level NUMERIC(14,3) NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSON,
    created_by BIGINT REFERENCES public.employees(employee_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    email VARCHAR(320) NOT NULL UNIQUE,
    phone VARCHAR(48),
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    credit_limit NUMERIC(16,2) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    preferences JSON,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(48) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    warehouse_id BIGINT NOT NULL REFERENCES public.warehouses(warehouse_id),
    assigned_employee_id BIGINT REFERENCES public.employees(employee_id),
    order_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(32) NOT NULL DEFAULT 'unpaid',
    fulfillment_priority INTEGER NOT NULL DEFAULT 0,
    subtotal_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    customer_note TEXT,
    internal_note TEXT,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id),
    product_id BIGINT NOT NULL REFERENCES public.products(product_id),
    sku_snapshot VARCHAR(64) NOT NULL,
    name_snapshot VARCHAR(240) NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(16,2) NOT NULL,
    fulfillment_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    shipment_number VARCHAR(48) NOT NULL UNIQUE,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id),
    warehouse_id BIGINT NOT NULL REFERENCES public.warehouses(warehouse_id),
    packed_by_employee_id BIGINT REFERENCES public.employees(employee_id),
    carrier_name VARCHAR(120),
    service_level VARCHAR(80),
    tracking_number VARCHAR(180),
    shipment_status VARCHAR(32) NOT NULL DEFAULT 'ready',
    shipping_address TEXT NOT NULL,
    package_count INTEGER NOT NULL DEFAULT 1,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES public.shipments(shipment_id),
    order_item_id BIGINT NOT NULL REFERENCES public.order_items(order_item_id),
    quantity NUMERIC(14,3) NOT NULL,
    picked_at TIMESTAMPTZ,
    packed_at TIMESTAMPTZ,
    UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id),
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    transaction_type VARCHAR(32) NOT NULL,
    transaction_status VARCHAR(32) NOT NULL,
    amount NUMERIC(16,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response JSON,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_identifier VARCHAR(96) NOT NULL UNIQUE,
    actor_employee_id BIGINT REFERENCES public.employees(employee_id),
    actor_username VARCHAR(160) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(80) NOT NULL,
    previous_values JSON,
    new_values JSON,
    request_identifier VARCHAR(120),
    event_message TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department_active
ON public.employees (department, active);

CREATE INDEX idx_warehouses_country_active
ON public.warehouses (country_code, active);

CREATE INDEX idx_categories_parent_active
ON public.categories (parent_category_id, active);

CREATE INDEX idx_products_category_active
ON public.products (product_category_id, discontinued);

CREATE INDEX idx_products_name
ON public.products (product_name);

CREATE INDEX idx_customers_name
ON public.customers (legal_name);

CREATE INDEX idx_customers_registered_at
ON public.customers (registered_at);

CREATE INDEX idx_orders_customer_created
ON public.orders (customer_id, placed_at DESC);

CREATE INDEX idx_orders_status_priority
ON public.orders (order_status, fulfillment_priority DESC, placed_at);

CREATE INDEX idx_orders_warehouse_status
ON public.orders (warehouse_id, order_status);

CREATE INDEX idx_order_items_product
ON public.order_items (product_id);

CREATE INDEX idx_shipments_order_status
ON public.shipments (order_id, shipment_status);

CREATE INDEX idx_shipments_tracking
ON public.shipments (tracking_number);

CREATE INDEX idx_shipment_items_order_item
ON public.shipment_items (order_item_id);

CREATE INDEX idx_payment_transactions_order
ON public.payment_transactions (order_id, processed_at DESC);

CREATE INDEX idx_payment_transactions_customer
ON public.payment_transactions (customer_id, processed_at DESC);

CREATE INDEX idx_audit_events_entity
ON public.audit_events (entity_type, entity_id, occurred_at DESC);

CREATE INDEX idx_audit_events_actor_time
ON public.audit_events (actor_username, occurred_at DESC);

REVOKE ALL ON public.employees FROM PUBLIC;
REVOKE ALL ON public.warehouses FROM PUBLIC;
REVOKE ALL ON public.categories FROM PUBLIC;
REVOKE ALL ON public.product_categories FROM PUBLIC;
REVOKE ALL ON public.products FROM PUBLIC;
REVOKE ALL ON public.customers FROM PUBLIC;
REVOKE ALL ON public.orders FROM PUBLIC;
REVOKE ALL ON public.order_items FROM PUBLIC;
REVOKE ALL ON public.shipments FROM PUBLIC;
REVOKE ALL ON public.shipment_items FROM PUBLIC;
REVOKE ALL ON public.payment_transactions FROM PUBLIC;
REVOKE ALL ON public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_role;
GRANT USAGE ON SCHEMA public TO fulfillment_role;
GRANT USAGE ON SCHEMA public TO reporting_role;

GRANT SELECT, INSERT, UPDATE ON public.customers TO application_role;
GRANT SELECT, INSERT, UPDATE ON public.orders TO application_role;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO application_role;
GRANT SELECT ON public.products TO application_role;
GRANT SELECT ON public.product_categories TO application_role;
GRANT SELECT ON public.categories TO application_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_role;

GRANT SELECT ON public.employees TO fulfillment_role;
GRANT SELECT ON public.warehouses TO fulfillment_role;
GRANT SELECT ON public.products TO fulfillment_role;
GRANT SELECT ON public.product_categories TO fulfillment_role;
GRANT SELECT ON public.categories TO fulfillment_role;
GRANT SELECT, UPDATE ON public.orders TO fulfillment_role;
GRANT SELECT, UPDATE ON public.order_items TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON public.shipments TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON public.shipment_items TO fulfillment_role;
GRANT INSERT ON public.audit_events TO fulfillment_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO fulfillment_role;

GRANT SELECT ON public.employees TO reporting_role;
GRANT SELECT ON public.warehouses TO reporting_role;
GRANT SELECT ON public.categories TO reporting_role;
GRANT SELECT ON public.product_categories TO reporting_role;
GRANT SELECT ON public.products TO reporting_role;
GRANT SELECT ON public.customers TO reporting_role;
GRANT SELECT ON public.orders TO reporting_role;
GRANT SELECT ON public.order_items TO reporting_role;
GRANT SELECT ON public.shipments TO reporting_role;
GRANT SELECT ON public.shipment_items TO reporting_role;
GRANT SELECT ON public.payment_transactions TO reporting_role;
GRANT SELECT ON public.audit_events TO reporting_role;

GRANT SELECT ON SEQUENCE public.employees_employee_id_seq TO application_role;
GRANT SELECT ON SEQUENCE public.customers_customer_id_seq TO application_role;
GRANT SELECT ON SEQUENCE public.orders_order_id_seq TO application_role;
GRANT SELECT ON SEQUENCE public.order_items_order_item_id_seq TO application_role;

GRANT SELECT ON SEQUENCE public.shipments_shipment_id_seq TO fulfillment_role;
GRANT SELECT ON SEQUENCE public.shipment_items_shipment_item_id_seq TO fulfillment_role;
GRANT SELECT ON SEQUENCE public.audit_events_audit_event_id_seq TO fulfillment_role;

REVOKE INSERT, UPDATE, DELETE ON public.employees FROM application_role;
REVOKE INSERT, UPDATE, DELETE ON public.products FROM fulfillment_role;
REVOKE INSERT, UPDATE, DELETE ON public.customers FROM reporting_role;
REVOKE INSERT, UPDATE, DELETE ON public.orders FROM reporting_role;
REVOKE INSERT, UPDATE, DELETE ON public.payment_transactions FROM reporting_role;