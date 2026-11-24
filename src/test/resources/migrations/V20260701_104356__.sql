CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
REVOKE ALL ON SCHEMA app FROM public;
GRANT ALL PRIVILEGES ON SCHEMA app TO app_admin;
GRANT USAGE ON SCHEMA app TO app_writer, app_reader;
CREATE TABLE app.customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES app.customers(id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    status TEXT NOT NULL DEFAULT 'pending'
);
CREATE TABLE app.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES app.orders(id),
    product_id INTEGER NOT NULL REFERENCES app.products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price NUMERIC(10,2) NOT NULL,
    UNIQUE (order_id, product_id)
);
CREATE INDEX idx_customers_email ON app.customers(email);
CREATE INDEX idx_orders_customer ON app.orders(customer_id);
CREATE INDEX idx_order_items_order ON app.order_items(order_id);
REVOKE ALL ON ALL TABLES IN SCHEMA app FROM public;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app FROM public;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app TO app_reader;