CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE data_loader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA sales AUTHORIZATION app_user;
CREATE TABLE sales.customers (customer_id SERIAL PRIMARY KEY, first_name TEXT NOT NULL, last_name TEXT NOT NULL, email TEXT UNIQUE, phone TEXT, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE TABLE sales.products (product_id SERIAL PRIMARY KEY, sku TEXT UNIQUE NOT NULL, name TEXT NOT NULL, description TEXT, unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0), active BOOLEAN NOT NULL DEFAULT TRUE);
CREATE TABLE sales.warehouses (warehouse_id SERIAL PRIMARY KEY, name TEXT NOT NULL UNIQUE, location TEXT);
CREATE TABLE sales.inventory_levels (warehouse_id INT NOT NULL REFERENCES sales.warehouses(warehouse_id), product_id INT NOT NULL REFERENCES sales.products(product_id), available_qty INT NOT NULL DEFAULT 0 CHECK (available_qty >= 0), CONSTRAINT inventory_levels_pk PRIMARY KEY (warehouse_id, product_id));
CREATE TABLE sales.orders (order_id SERIAL PRIMARY KEY, customer_id INT NOT NULL REFERENCES sales.customers(customer_id), order_status TEXT NOT NULL DEFAULT 'pending', total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0), placed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE TABLE sales.order_items (order_item_id SERIAL PRIMARY KEY, order_id INT NOT NULL REFERENCES sales.orders(order_id), product_id INT NOT NULL REFERENCES sales.products(product_id), unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0), quantity INT NOT NULL CHECK (quantity > 0), line_total NUMERIC(14,2) NOT NULL CHECK (line_total >= 0));
CREATE TABLE sales.shipments (shipment_id SERIAL PRIMARY KEY, order_id INT NOT NULL REFERENCES sales.orders(order_id), carrier TEXT NOT NULL, tracking_number TEXT, shipped_at TIMESTAMPTZ, delivered_at TIMESTAMPTZ);
CREATE TABLE sales.payments (payment_id SERIAL PRIMARY KEY, order_id INT NOT NULL REFERENCES sales.orders(order_id), amount NUMERIC(14,2) NOT NULL CHECK (amount >= 0), payment_method TEXT NOT NULL, paid_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
GRANT USAGE ON SCHEMA sales TO reporting_user, data_loader;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA sales TO data_loader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO app_user