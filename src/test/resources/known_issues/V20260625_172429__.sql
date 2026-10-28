CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app AUTHORIZATION postgres;
CREATE TABLE app.customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
CREATE TABLE app.orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES app.customers(id) ON DELETE CASCADE,
    order_date DATE NOT NULL DEFAULT current_date,
    total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0)
);
CREATE TABLE app.order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES app.products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE app.shipments (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders(id) ON DELETE CASCADE,
    shipped_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    tracking_number TEXT UNIQUE NOT NULL
);
CREATE INDEX idx_orders_customer_id ON app.orders(customer_id);
CREATE INDEX idx_order_items_order_id ON app.order_items(order_id);
CREATE INDEX idx_shipments_order_id ON app.shipments(order_id);
REVOKE ALL ON SCHEMA app FROM public;
GRANT USAGE ON SCHEMA app TO app_user, report_user, manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO report_user;
GRANT SELECT ON app.customers, app.products TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.orders, app.order_items, app.shipments TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO report_user;
GRANT USAGE, SELECT ON app.orders_id_seq, app.order_items_id_seq, app.shipments_id_seq TO manager_user;