CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE, CREATE ON SCHEMA app TO app_admin;
GRANT USAGE ON SCHEMA app TO app_user;
CREATE TABLE app.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);
CREATE TABLE app.orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    placed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    FOREIGN KEY (user_id) REFERENCES app.users(id)
);
CREATE TABLE app.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES app.orders(id),
    FOREIGN KEY (product_id) REFERENCES app.products(id)
);
CREATE INDEX idx_orders_user_id ON app.orders(user_id);
CREATE INDEX idx_order_items_order_id ON app.order_items(order_id);
CREATE INDEX idx_order_items_product_id ON app.order_items(product_id);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app.users TO app_admin;
GRANT SELECT ON TABLE app.users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app.products TO app_admin;
GRANT SELECT ON TABLE app.products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app.orders TO app_admin;
GRANT SELECT, INSERT ON TABLE app.orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app.order_items TO app_admin;
GRANT SELECT, INSERT ON TABLE app.order_items TO app_user;
GRANT USAGE, SELECT ON SEQUENCE app.users_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE app.products_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE app.orders_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE app.order_items_id_seq TO app_user;
REVOKE ALL ON TABLE app.users FROM PUBLIC;
REVOKE ALL ON TABLE app.products FROM PUBLIC;
REVOKE ALL ON TABLE app.orders FROM PUBLIC;
REVOKE ALL ON TABLE app.order_items FROM PUBLIC;