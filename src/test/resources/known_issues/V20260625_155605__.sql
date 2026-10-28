CREATE USER app_owner WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TYPE order_status AS ENUM ('pending','paid','shipped','cancelled');
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    status order_status NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE order_items (
    order_id BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);
CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    last_updated TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE VIEW customer_order_summary AS
    SELECT c.id AS customer_id, c.name, COUNT(o.id) AS total_orders, COALESCE(SUM(o.total_amount),0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.id = o.customer_id
    GROUP BY c.id, c.name;
ALTER TABLE customers OWNER TO app_owner;
ALTER TABLE products OWNER TO app_owner;
ALTER TABLE orders OWNER TO app_owner;
ALTER TABLE order_items OWNER TO app_owner;
ALTER TABLE inventory OWNER TO app_owner;
ALTER TABLE customer_order_summary OWNER TO app_owner;
GRANT INSERT, SELECT, UPDATE, DELETE ON customers, products, orders, order_items, inventory TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT SELECT ON customers, products, orders, order_items, inventory, customer_order_summary TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT USAGE ON TYPE order_status TO app_owner, app_readonly;
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);