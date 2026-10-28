CREATE SCHEMA auth;
CREATE SCHEMA sales;

CREATE TABLE auth.roles (
    role_id SERIAL PRIMARY KEY,
    role_name TEXT NOT NULL UNIQUE
);
CREATE TABLE auth.users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE auth.user_roles (
    user_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES auth.users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES auth.roles(role_id) ON DELETE CASCADE
);

CREATE TABLE sales.categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE sales.products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    sku TEXT NOT NULL UNIQUE,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    FOREIGN KEY (category_id) REFERENCES sales.categories(category_id)
);
CREATE TABLE sales.orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    status TEXT NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES auth.users(user_id)
);
CREATE TABLE sales.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id) REFERENCES sales.orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES sales.products(product_id)
);
CREATE TABLE sales.audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    operation TEXT NOT NULL,
    performed_by INTEGER REFERENCES auth.users(user_id),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    details JSON
);

CREATE INDEX idx_products_category_id ON sales.products (category_id);
CREATE INDEX idx_orders_user_id ON sales.orders (user_id);
CREATE INDEX idx_order_items_order_id ON sales.order_items (order_id);
CREATE INDEX idx_order_items_product_id ON sales.order_items (product_id);

CREATE ROLE app_admin;
CREATE ROLE app_writer;
CREATE ROLE app_reader;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER carol WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO alice;
GRANT app_writer TO bob;
GRANT app_reader TO carol;

GRANT USAGE ON SCHEMA auth TO app_admin, app_writer;
GRANT USAGE ON SCHEMA sales TO app_admin, app_writer, app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA auth TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO app_admin;

GRANT SELECT, INSERT, UPDATE ON sales.orders, sales.order_items, sales.products TO app_writer;
GRANT SELECT ON sales.categories TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA sales TO app_reader;

INSERT INTO auth.roles (role_name) VALUES ('admin'), ('writer'), ('reader');
INSERT INTO auth.users (username, email, password_hash) VALUES ('alice','alice@example.com','iAmAHighlySecure!Password!1'),('bob','bob@example.com','iAmAHighlySecure!Password!1'),('carol','carol@example.com','iAmAHighlySecure!Password!1');
INSERT INTO auth.user_roles (user_id, role_id) VALUES
    ((SELECT user_id FROM auth.users WHERE username='alice'),(SELECT role_id FROM auth.roles WHERE role_name='admin')),
    ((SELECT user_id FROM auth.users WHERE username='bob'),(SELECT role_id FROM auth.roles WHERE role_name='writer')),
    ((SELECT user_id FROM auth.users WHERE username='carol'),(SELECT role_id FROM auth.roles WHERE role_name='reader'));