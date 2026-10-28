CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app AUTHORIZATION app_admin;
CREATE SCHEMA audit AUTHORIZATION app_admin;
CREATE TABLE app.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE app.addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    street VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50),
    zip_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    FOREIGN KEY (customer_id) REFERENCES app.customers(customer_id)
);
CREATE TABLE app.products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE app.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT now(),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    total NUMERIC(12,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES app.customers(customer_id)
);
CREATE TABLE app.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES app.orders(order_id),
    FOREIGN KEY (product_id) REFERENCES app.products(product_id)
);
CREATE TABLE app.payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    paid_amount NUMERIC(12,2) NOT NULL,
    paid_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    method VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES app.orders(order_id)
);
CREATE TABLE audit.change_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    changed_by VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    change_data JSON
);
REVOKE ALL ON SCHEMA public FROM public;
GRANT USAGE ON SCHEMA app TO app_user, app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT USAGE ON SCHEMA audit TO app_admin;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA audit TO app_admin;
CREATE INDEX idx_customers_email ON app.customers(email);
CREATE INDEX idx_orders_customer_id ON app.orders(customer_id);
CREATE INDEX idx_order_items_order_id ON app.order_items(order_id);
CREATE INDEX idx_order_items_product_id ON app.order_items(product_id);
CREATE INDEX idx_payments_order_id ON app.payments(order_id);