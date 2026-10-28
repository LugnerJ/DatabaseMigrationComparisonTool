DROP SCHEMA IF EXISTS e_commerce CASCADE;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS readonly_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA e_commerce;
CREATE TABLE e_commerce.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE e_commerce.categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE e_commerce.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES e_commerce.categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE e_commerce.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES e_commerce.customers(customer_id),
    order_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled'))
);
CREATE TABLE e_commerce.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES e_commerce.orders(order_id),
    product_id INTEGER NOT NULL REFERENCES e_commerce.products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE e_commerce.payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES e_commerce.orders(order_id),
    payment_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    method VARCHAR(50) NOT NULL
);
CREATE TABLE e_commerce.inventory (
    product_id INTEGER PRIMARY KEY REFERENCES e_commerce.products(product_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0)
);
CREATE TABLE e_commerce.shippers (
    shipper_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(25)
);
CREATE TABLE e_commerce.shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES e_commerce.orders(order_id),
    shipper_id INTEGER NOT NULL REFERENCES e_commerce.shippers(shipper_id),
    shipped_date TIMESTAMPTZ,
    tracking_code VARCHAR(100) UNIQUE
);
CREATE INDEX idx_ecom_orders_customer_id ON e_commerce.orders(customer_id);
CREATE INDEX idx_ecom_order_items_order_id ON e_commerce.order_items(order_id);
CREATE INDEX idx_ecom_order_items_product_id ON e_commerce.order_items(product_id);
CREATE INDEX idx_ecom_inventory_quantity ON e_commerce.inventory(quantity_on_hand);
REVOKE ALL ON SCHEMA e_commerce FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA e_commerce FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA e_commerce FROM PUBLIC;
GRANT USAGE ON SCHEMA e_commerce TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA e_commerce TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA e_commerce TO admin_user;
GRANT USAGE ON SCHEMA e_commerce TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA e_commerce TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA e_commerce TO app_user;
GRANT USAGE ON SCHEMA e_commerce TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA e_commerce TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA e_commerce TO readonly_user;