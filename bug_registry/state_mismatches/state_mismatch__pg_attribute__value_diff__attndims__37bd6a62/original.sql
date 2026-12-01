DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP ROLE IF EXISTS sales_rep;
DROP ROLE IF EXISTS inventory_manager;
DROP ROLE IF EXISTS analytics_viewer;
CREATE TABLE customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    first_name  TEXT        NOT NULL,
    last_name   TEXT        NOT NULL,
    email       TEXT UNIQUE,
    signup_date TIMESTAMPTZ NOT NULL DEFAULT now(),
    metadata    JSON                 DEFAULT '{}'::JSON
);
CREATE TABLE products
(
    product_id  BIGSERIAL PRIMARY KEY,
    sku         TEXT UNIQUE    NOT NULL,
    name        TEXT           NOT NULL,
    description TEXT,
    price       NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    available   BOOLEAN        NOT NULL DEFAULT TRUE,
    tags        TEXT[]
);
CREATE TABLE orders
(
    order_id     BIGSERIAL PRIMARY KEY,
    customer_id  BIGINT         NOT NULL REFERENCES customers (customer_id) ON DELETE CASCADE,
    order_date   TIMESTAMPTZ    NOT NULL DEFAULT now(),
    status       TEXT           NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0
);
CREATE TABLE order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id      BIGINT         NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id    BIGINT         NOT NULL REFERENCES products (product_id) ON DELETE RESTRICT,
    quantity      INT            NOT NULL CHECK (quantity > 0),
    unit_price    NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0)
);
CREATE ROLE sales_rep LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE inventory_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_viewer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO sales_rep;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_rep;
GRANT SELECT ON products TO analytics_viewer;
GRANT SELECT ON orders TO analytics_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO inventory_manager;
GRANT SELECT, UPDATE ON order_items TO inventory_manager;
GRANT USAGE ON SEQUENCE customers_customer_id_seq TO sales_rep;
GRANT USAGE ON SEQUENCE products_product_id_seq TO inventory_manager;
GRANT USAGE ON SEQUENCE orders_order_id_seq TO sales_rep;
GRANT USAGE ON SEQUENCE order_items_order_item_id_seq TO inventory_manager