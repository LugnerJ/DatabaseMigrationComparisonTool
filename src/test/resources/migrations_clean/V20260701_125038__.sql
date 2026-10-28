CREATE ROLE analytics_ro LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_ops LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS commerce;
CREATE TABLE commerce.customers (customer_id bigserial PRIMARY KEY, name text NOT NULL, email text UNIQUE NOT NULL, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE commerce.products (product_id bigserial PRIMARY KEY, sku text UNIQUE NOT NULL, name text NOT NULL, description text, price numeric(12,2) NOT NULL CHECK (price >= 0));
CREATE TABLE commerce.warehouses (warehouse_id bigserial PRIMARY KEY, name text NOT NULL, location text NOT NULL, capacity integer NOT NULL CHECK (capacity > 0));
CREATE TABLE commerce.inventory (inventory_id bigserial PRIMARY KEY, warehouse_id bigint NOT NULL REFERENCES commerce.warehouses(warehouse_id), product_id bigint NOT NULL REFERENCES commerce.products(product_id), stock integer NOT NULL DEFAULT 0 CHECK (stock >= 0), CONSTRAINT ux_inventory_warehouse_product UNIQUE (warehouse_id, product_id));
CREATE TABLE commerce.orders (order_id bigserial PRIMARY KEY, customer_id bigint NOT NULL REFERENCES commerce.customers(customer_id), order_date timestamptz NOT NULL DEFAULT now(), status text NOT NULL CHECK (status IN ('pending','confirmed','shipped','delivered','cancelled')), shipping_address text NOT NULL, total_amount numeric(12,2) NOT NULL CHECK (total_amount >= 0));
CREATE TABLE commerce.order_items (order_item_id bigserial PRIMARY KEY, order_id bigint NOT NULL REFERENCES commerce.orders(order_id) ON DELETE CASCADE, product_id bigint NOT NULL REFERENCES commerce.products(product_id), quantity integer NOT NULL CHECK (quantity > 0), unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0), UNIQUE(order_id, product_id));
CREATE TABLE commerce.shipments (shipment_id bigserial PRIMARY KEY, order_id bigint NOT NULL REFERENCES commerce.orders(order_id) ON DELETE RESTRICT, warehouse_id bigint NOT NULL REFERENCES commerce.warehouses(warehouse_id), shipped_at timestamptz, expected_delivery timestamptz, carrier text, tracking_number text, CONSTRAINT ux_shipments_order UNIQUE (order_id));
GRANT USAGE ON SCHEMA commerce TO analytics_ro;
GRANT SELECT ON ALL TABLES IN SCHEMA commerce TO analytics_ro;
GRANT SELECT ON commerce.shipments TO analytics_ro;
GRANT SELECT, INSERT, UPDATE ON commerce.orders, commerce.order_items TO sales_ops;
GRANT SELECT ON commerce.products TO sales_ops;
GRANT SELECT, UPDATE ON commerce.inventory TO sales_ops