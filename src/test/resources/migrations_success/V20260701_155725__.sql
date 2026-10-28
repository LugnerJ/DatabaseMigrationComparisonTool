DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP USER IF EXISTS readwrite_user;
DROP USER IF EXISTS readonly_user;
CREATE USER readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    status TEXT NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
REVOKE ALL ON TABLE customers, products, orders, order_items FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers, products, orders, order_items TO readwrite_user;
GRANT SELECT ON TABLE customers, products, orders, order_items TO readonly_user;
ALTER TABLE customers OWNER TO readwrite_user;
ALTER TABLE products OWNER TO readwrite_user;
ALTER TABLE orders OWNER TO readwrite_user;
ALTER TABLE order_items OWNER TO readwrite_user;
GRANT USAGE ON SEQUENCE customers_id_seq, products_id_seq, orders_id_seq TO readwrite_user;