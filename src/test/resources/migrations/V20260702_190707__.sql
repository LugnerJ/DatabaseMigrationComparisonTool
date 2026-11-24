DROP SCHEMA IF EXISTS store CASCADE;
CREATE SCHEMA store;
DROP ROLE IF EXISTS store_admin;
DROP ROLE IF EXISTS store_manager;
DROP ROLE IF EXISTS store_viewer;
CREATE ROLE store_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE store_manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE store_viewer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA store TO store_admin;
GRANT USAGE ON SCHEMA store TO store_manager;
GRANT USAGE ON SCHEMA store TO store_viewer;
DROP TABLE IF EXISTS store.categories CASCADE;
CREATE TABLE store.categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.products CASCADE;
CREATE TABLE store.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES store.categories(category_id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    sku TEXT NOT NULL UNIQUE,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.customers CASCADE;
CREATE TABLE store.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.addresses CASCADE;
CREATE TABLE store.addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES store.customers(customer_id) ON DELETE CASCADE,
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    postal_code TEXT NOT NULL,
    country CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.orders CASCADE;
CREATE TABLE store.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES store.customers(customer_id) ON DELETE CASCADE,
    shipping_address_id INTEGER NOT NULL REFERENCES store.addresses(address_id) ON DELETE CASCADE,
    status TEXT NOT NULL CHECK (status IN ('pending','processing','completed','cancelled')),
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.order_items CASCADE;
CREATE TABLE store.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES store.orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES store.products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.payments CASCADE;
CREATE TABLE store.payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES store.orders(order_id) ON DELETE CASCADE,
    amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    method TEXT NOT NULL CHECK (method IN ('credit_card','paypal','bank_transfer')),
    paid_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.shipments CASCADE;
CREATE TABLE store.shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES store.orders(order_id) ON DELETE CASCADE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    carrier TEXT,
    tracking_number TEXT,
    delivered_at TIMESTAMP WITH TIME ZONE
);
DROP TABLE IF EXISTS store.stores CASCADE;
CREATE TABLE store.stores (
    store_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    address_id INTEGER REFERENCES store.addresses(address_id) ON DELETE RESTRICT,
    manager_id INTEGER REFERENCES store.customers(customer_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP TABLE IF EXISTS store.inventories CASCADE;
CREATE TABLE store.inventories (
    inventory_id SERIAL PRIMARY KEY,
    store_id INTEGER NOT NULL REFERENCES store.stores(store_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES store.products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
DROP INDEX IF EXISTS store.idx_products_sku;
CREATE UNIQUE INDEX idx_products_sku ON store.products(sku);
DROP INDEX IF EXISTS store.idx_customers_email;
CREATE UNIQUE INDEX idx_customers_email ON store.customers(email);
DROP INDEX IF EXISTS store.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON store.orders(customer_id);
DROP INDEX IF EXISTS store.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON store.order_items(order_id);
DROP INDEX IF EXISTS store.idx_inventories_store_product;
CREATE UNIQUE INDEX idx_inventories_store_product ON store.inventories(store_id,product_id);
ALTER TABLE store.orders DROP COLUMN IF EXISTS special_instructions;
ALTER TABLE store.orders ADD COLUMN special_instructions TEXT;
ALTER TABLE store.orders DROP COLUMN IF EXISTS coupon_code;
ALTER TABLE store.orders ADD COLUMN coupon_code VARCHAR(20);
DROP INDEX IF EXISTS store.idx_orders_coupon_code;
CREATE INDEX idx_orders_coupon_code ON store.orders(coupon_code);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA store TO store_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA store TO store_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA store TO store_viewer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA store TO store_admin;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA store TO store_manager;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA store TO store_viewer;
GRANT store_viewer TO store_manager;
GRANT store_manager TO store_admin;