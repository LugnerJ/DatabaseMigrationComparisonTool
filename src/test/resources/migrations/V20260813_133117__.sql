DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS web_app_user;

CREATE ROLE app_user_role;
CREATE ROLE web_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_user_role;

CREATE TABLE public.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1
);

CREATE TABLE public.products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES public.customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'PENDING',
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE public.order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES public.orders(order_id),
    product_id INTEGER REFERENCES public.products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL
);

CREATE TABLE public.audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_data TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_role;

INSERT INTO public.customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO public.customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO public.customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.b@example.com');
INSERT INTO public.customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.w@example.com');
INSERT INTO public.customers (first_name, last_name, email) VALUES ('Charlie', 'Black', 'charlie.b@example.com');

INSERT INTO public.products (sku, product_name, unit_price, stock_count) VALUES ('P001', 'Widget A', 10.50, 100);
INSERT INTO public.products (sku, product_name, unit_price, stock_count) VALUES ('P002', 'Gadget B', 25.00, 50);
INSERT INTO public.products (sku, product_name, unit_price, stock_count) VALUES ('P003', 'Tool C', 15.75, 75);
INSERT INTO public.products (sku, product_name, unit_price, stock_count) VALUES ('P004', 'Device D', 100.00, 20);
INSERT INTO public.products (sku, product_name, unit_price, stock_count) VALUES ('P005', 'Accessory E', 5.00, 200);

ALTER TABLE public.customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE public.customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE public.products ADD COLUMN description TEXT;
ALTER TABLE public.products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE public.orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE public.orders ADD COLUMN carrier_name VARCHAR(50);

INSERT INTO public.orders (customer_id, total_amount, status) VALUES (1, 35.50, 'SHIPPED');
INSERT INTO public.orders (customer_id, total_amount, status) VALUES (2, 100.00, 'PROCESSING');
INSERT INTO public.orders (customer_id, total_amount, status) VALUES (3, 15.75, 'DELIVERED');
INSERT INTO public.orders (customer_id, total_amount, status) VALUES (4, 5.00, 'CANCELLED');
INSERT INTO public.orders (customer_id, total_amount, status) VALUES (5, 200.00, 'PENDING');

INSERT INTO public.audit_logs (table_name, action_type, changed_by) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO public.audit_logs (table_name, action_type, changed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO public.audit_logs (table_name, action_type, changed_by) VALUES ('orders', 'INSERT', 'system');
INSERT INTO public.audit_logs (table_name, action_type, changed_by) VALUES ('customers', 'UPDATE', 'admin');
INSERT INTO public.audit_logs (table_name, action_type, changed_by) VALUES ('products', 'UPDATE', 'system');

UPDATE public.customers SET is_active = TRUE WHERE customer_id = 1;
UPDATE public.customers SET is_active = FALSE WHERE customer_id = 2;
UPDATE public.products SET stock_count = 95 WHERE sku = 'P001';
UPDATE public.products SET unit_price = 27.50 WHERE sku = 'P002';
UPDATE public.orders SET status = 'COMPLETED' WHERE order_id = 1;

INSERT INTO public.order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 10.50);
INSERT INTO public.order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 2, 1, 25.00);
INSERT INTO public.order_items (order_id, product_id, quantity, price_at_purchase) VALUES (2, 4, 1, 100.00);
INSERT INTO public.order_items (order_id, product_id, quantity, price_at_purchase) VALUES (3, 3, 1, 15.75);
INSERT INTO public.order_items (order_id, product_id, quantity, price_at_purchase) VALUES (5, 4, 2, 100.00);

ALTER TABLE public.audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE public.audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE public.customers ADD COLUMN preferences TEXT;
ALTER TABLE public.products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE public.orders ADD COLUMN discount_code VARCHAR(20);

INSERT INTO public.audit_logs (table_name, action_type, changed_by, severity_level) VALUES ('order_items', 'INSERT', 'user_1', 1);
INSERT INTO public.audit_logs (table_name, action_type, changed_by, severity_level) VALUES ('order_items', 'INSERT', 'user_1', 1);
INSERT INTO public.audit_logs (table_name, action_type, changed_by, severity_level) VALUES ('order_items', 'INSERT', 'user_2', 1);
INSERT INTO public.audit_logs (table_name, action_type, changed_by, severity_level) VALUES ('order_items', 'INSERT', 'user_3', 1);
INSERT INTO public.audit_logs (table_name, action_type, changed_by, severity_level) VALUES ('order_items', 'INSERT', 'user_5', 1);