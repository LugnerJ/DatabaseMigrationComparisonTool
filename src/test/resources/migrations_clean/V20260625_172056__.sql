CREATE USER app_admin WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA sales AUTHORIZATION app_admin;
CREATE SCHEMA reporting AUTHORIZATION app_admin;
CREATE TABLE sales.products (
    product_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);
CREATE TABLE sales.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE sales.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES sales.customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    status TEXT NOT NULL DEFAULT 'pending'
);
CREATE TABLE sales.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES sales.orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES sales.products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL
);
CREATE INDEX idx_orders_customer_id ON sales.orders(customer_id);
GRANT USAGE ON SCHEMA sales TO app_user, report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO report_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO report_user;
CREATE TABLE reporting.sales_summary (
    summary_id SERIAL PRIMARY KEY,
    report_date DATE NOT NULL,
    total_orders INTEGER NOT NULL,
    total_revenue NUMERIC(12,2) NOT NULL
);
CREATE INDEX idx_sales_summary_report_date ON reporting.sales_summary(report_date);
GRANT USAGE ON SCHEMA reporting TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO report_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO report_user;