-- Reproducer for cedar_failure__0lp01__in_transaction_revoke_on_table__invalid_privilege_type_insert_delete_tru__7957f57d
-- Signature: CEDAR_FAILURE|0LP01|IN TRANSACTION: REVOKE ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_155655__.sql: 53 -> 12 statements, 220 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.organizations (
    organization_id BIGSERIAL
);

CREATE TABLE public.addresses (
    address_id BIGSERIAL
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL
);

CREATE TABLE public.categories (
    category_id BIGSERIAL
);

CREATE TABLE public.products (
    product_id BIGSERIAL
);

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL
);

CREATE TABLE public.inventory_movements (
    movement_id BIGSERIAL
);

CREATE TABLE public.orders (
    order_id BIGSERIAL
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL
);

REVOKE ALL PRIVILEGES ON
    public.organizations_organization_id_seq,
    public.addresses_address_id_seq,
    public.customers_customer_id_seq,
    public.categories_category_id_seq,
    public.products_product_id_seq,
    public.warehouses_warehouse_id_seq,
    public.inventory_movements_movement_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.audit_events_audit_event_id_seq
FROM app_reader;
