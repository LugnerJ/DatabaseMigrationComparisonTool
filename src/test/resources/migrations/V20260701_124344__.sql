CREATE SCHEMA e_commerce;
CREATE TABLE e_commerce.customers(
    customer_id BIGSERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);
CREATE TABLE e_commerce.products(
    product_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
CREATE TABLE e_commerce.orders(
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES e_commerce.customers(customer_id) ON DELETE CASCADE,
    order_status TEXT NOT NULL DEFAULT 'pending',
    order_date DATE NOT NULL DEFAULT current_date,
    CHECK (order_status IN ('pending','completed','canceled'))
);
CREATE TABLE e_commerce.order_items(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES e_commerce.orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES e_commerce.products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA e_commerce TO admin_user;
GRANT USAGE ON SCHEMA e_commerce TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA e_commerce TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA e_commerce TO readonly_user;
ALTER TABLE e_commerce.customers ADD COLUMN vip BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE e_commerce.orders ADD COLUMN total_amount NUMERIC(12,2) NOT NULL DEFAULT 0;