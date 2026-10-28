CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA management;
REVOKE ALL ON SCHEMA management FROM PUBLIC;
CREATE TABLE management.customers (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE management.products (
    id SERIAL PRIMARY KEY,
    sku TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE management.orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES management.customers(id) ON DELETE CASCADE,
    status TEXT NOT NULL DEFAULT 'pending',
    total NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (total >= 0),
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE management.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES management.orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES management.products(id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(12,2) NOT NULL CHECK (line_total = quantity * unit_price)
);
CREATE TABLE management.payments (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES management.orders(id) ON DELETE CASCADE,
    amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    paid_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    payment_method TEXT NOT NULL CHECK (payment_method IN ('credit_card', 'bank_transfer', 'cash'))
);
CREATE INDEX idx_customers_email ON management.customers(email);
CREATE INDEX idx_orders_customer_id ON management.orders(customer_id);
CREATE INDEX idx_order_items_product_id ON management.order_items(product_id);
CREATE INDEX idx_payments_order_id ON management.payments(order_id);
REVOKE ALL ON ALL TABLES IN SCHEMA management FROM PUBLIC;
GRANT USAGE ON SCHEMA management TO app_readonly, app_readwrite;
GRANT SELECT ON management.customers, management.products, management.orders, management.order_items, management.payments TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON management.customers, management.products, management.orders, management.order_items, management.payments TO app_readwrite;