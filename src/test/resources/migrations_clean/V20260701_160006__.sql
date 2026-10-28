DROP SCHEMA IF EXISTS ecommerce CASCADE;
DROP ROLE IF EXISTS ecommerce_app;
DROP ROLE IF EXISTS ecommerce_analyst;
DROP ROLE IF EXISTS ecommerce_admin;
CREATE ROLE ecommerce_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA ecommerce;
CREATE TABLE ecommerce.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE ecommerce.products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE ecommerce.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    FOREIGN KEY (customer_id) REFERENCES ecommerce.customers(customer_id) ON DELETE CASCADE
);
CREATE TABLE ecommerce.order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES ecommerce.orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES ecommerce.products(product_id) ON DELETE CASCADE
);
CREATE INDEX idx_orders_customer_id ON ecommerce.orders(customer_id);
CREATE INDEX idx_order_items_product_id ON ecommerce.order_items(product_id);
GRANT USAGE ON SCHEMA ecommerce TO ecommerce_admin, ecommerce_analyst, ecommerce_app;
GRANT ALL PRIVILEGES ON SCHEMA ecommerce TO ecommerce_admin;
GRANT SELECT ON ecommerce.customers TO ecommerce_analyst;
GRANT SELECT ON ecommerce.orders TO ecommerce_analyst;
GRANT SELECT ON ecommerce.products TO ecommerce_analyst;
GRANT SELECT ON ecommerce.order_items TO ecommerce_analyst;
GRANT SELECT, INSERT, UPDATE ON ecommerce.customers TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce.orders TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE ON ecommerce.products TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE ON ecommerce.order_items TO ecommerce_app;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA ecommerce TO ecommerce_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA ecommerce TO ecommerce_admin;