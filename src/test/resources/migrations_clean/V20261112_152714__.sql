DROP VIEW IF EXISTS order_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS shop_reader_user;
DROP ROLE IF EXISTS shop_writer_user;
DROP ROLE IF EXISTS shop_readonly;
DROP ROLE IF EXISTS shop_readwrite;
CREATE ROLE shop_readonly NOLOGIN;
CREATE ROLE shop_readwrite NOLOGIN;
CREATE ROLE shop_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT shop_readonly TO shop_reader_user;
GRANT shop_readwrite TO shop_writer_user;
CREATE TABLE categories (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name varchar(120) NOT NULL UNIQUE,
    description text,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE products (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id uuid NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    sku varchar(64) NOT NULL UNIQUE,
    name varchar(200) NOT NULL,
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE customers (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    email varchar(255) NOT NULL UNIQUE CHECK (position('@' in email) > 0),
    full_name varchar(200) NOT NULL,
    phone varchar(32),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE addresses (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id uuid NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    label varchar(50) NOT NULL DEFAULT 'home',
    street varchar(255) NOT NULL,
    city varchar(120) NOT NULL,
    postal_code varchar(20) NOT NULL,
    country_code char(2) NOT NULL CHECK (country_code ~ '^[A-Z]{2}$'),
    is_default boolean NOT NULL DEFAULT false
);
CREATE TABLE orders (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id uuid NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    shipping_address_id uuid REFERENCES addresses(id),
    status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    total_amount numeric(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE order_items (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id uuid NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id uuid NOT NULL REFERENCES products(id),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total numeric(14,2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT uq_order_product UNIQUE (order_id, product_id)
);
ALTER TABLE customers ADD COLUMN loyalty_points integer NOT NULL DEFAULT 0;
ALTER TABLE orders ADD COLUMN notes text;
ALTER TABLE products ADD COLUMN weight_grams numeric(10,2);
ALTER TABLE addresses ADD COLUMN delivery_instructions text;
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_active_name ON products (active, name);
CREATE INDEX idx_addresses_customer ON addresses (customer_id);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status ON orders (status);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE VIEW order_summary AS
SELECT
    o.id AS order_id,
    c.email AS customer_email,
    o.status,
    o.total_amount,
    o.placed_at,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units
FROM orders o
JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.email, o.status, o.total_amount, o.placed_at;
REVOKE ALL ON categories, products, customers, addresses, orders, order_items, order_summary FROM PUBLIC;
GRANT SELECT ON categories, products, customers, addresses, orders, order_items, order_summary TO shop_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, products, customers, addresses, orders, order_items TO shop_readwrite;
GRANT SELECT ON order_summary TO shop_readwrite;