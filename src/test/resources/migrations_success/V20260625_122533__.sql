CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
CREATE SCHEMA reporting;
CREATE SEQUENCE app.order_seq START 1;
CREATE TABLE app.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.products (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.orders (
    order_id BIGINT PRIMARY KEY DEFAULT NEXTVAL('app.order_seq'),
    customer_id BIGINT NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total NUMERIC(12,2) NOT NULL CHECK (total >= 0),
    FOREIGN KEY (customer_id) REFERENCES app.customers(customer_id) ON DELETE CASCADE
);
CREATE TABLE app.order_items (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_at_order NUMERIC(10,2) NOT NULL CHECK (price_at_order >= 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES app.orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES app.products(id) ON DELETE RESTRICT
);
CREATE INDEX idx_customers_email ON app.customers(email);
CREATE INDEX idx_orders_customer_id ON app.orders(customer_id);
CREATE VIEW reporting.customer_orders AS
    SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.total
    FROM app.customers c
    JOIN app.orders o ON c.customer_id = o.customer_id;
CREATE VIEW reporting.sales_summary AS
    SELECT p.id AS product_id, p.name, SUM(oi.quantity * oi.price_at_order) AS revenue
    FROM app.order_items oi
    JOIN app.products p ON oi.product_id = p.id
    GROUP BY p.id, p.name;
GRANT USAGE ON SCHEMA app TO app_user;
GRANT USAGE ON SCHEMA app TO report_user;
GRANT USAGE ON SCHEMA reporting TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT USAGE, SELECT ON SEQUENCE app.order_seq TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO report_user;
GRANT ALL PRIVILEGES ON SCHEMA app TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO admin_user;
GRANT ALL PRIVILEGES ON SCHEMA reporting TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO admin_user;