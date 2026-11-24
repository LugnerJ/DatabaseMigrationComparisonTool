CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE order_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE product_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA sales AUTHORIZATION order_manager;
CREATE SCHEMA catalog AUTHORIZATION product_manager;
CREATE TABLE sales.customers (
    id serial PRIMARY KEY,
    name text NOT NULL,
    email text UNIQUE NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now()
);
CREATE TABLE sales.orders (
    id serial PRIMARY KEY,
    customer_id integer NOT NULL,
    status text NOT NULL DEFAULT 'pending',
    total numeric(10,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES sales.customers(id) ON DELETE CASCADE
);
CREATE INDEX idx_orders_created_at ON sales.orders(created_at);
CREATE TABLE sales.order_items (
    id serial PRIMARY KEY,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL CHECK (quantity > 0),
    price numeric(10,2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES sales.orders(id) ON DELETE CASCADE
);
CREATE INDEX idx_order_items_order_id ON sales.order_items(order_id);
CREATE TABLE sales.payments (
    id serial PRIMARY KEY,
    order_id integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    paid_at timestamp with time zone NOT NULL DEFAULT now(),
    method text NOT NULL,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES sales.orders(id) ON DELETE CASCADE
);
CREATE TABLE catalog.categories (
    id serial PRIMARY KEY,
    name text UNIQUE NOT NULL
);
CREATE TABLE catalog.products (
    id serial PRIMARY KEY,
    category_id integer NOT NULL,
    name text NOT NULL,
    description text,
    price numeric(10,2) NOT NULL DEFAULT 0,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES catalog.categories(id) ON DELETE RESTRICT
);
CREATE INDEX idx_products_price ON catalog.products(price);
CREATE INDEX idx_products_created_at ON catalog.products(created_at);
CREATE TABLE catalog.tags (
    id serial PRIMARY KEY,
    name text UNIQUE NOT NULL
);
CREATE TABLE catalog.product_tags (
    product_id integer NOT NULL,
    tag_id integer NOT NULL,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT fk_product_tags_product FOREIGN KEY (product_id) REFERENCES catalog.products(id) ON DELETE CASCADE,
    CONSTRAINT fk_product_tags_tag FOREIGN KEY (tag_id) REFERENCES catalog.tags(id) ON DELETE CASCADE
);
GRANT USAGE ON SCHEMA sales TO app_user, analyst;
GRANT USAGE ON SCHEMA catalog TO app_user, analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA catalog TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA catalog TO analyst;
GRANT INSERT, UPDATE, DELETE ON sales.orders, sales.order_items, sales.payments TO order_manager;
GRANT SELECT ON sales.customers, sales.orders, sales.order_items, sales.payments TO order_manager;
GRANT INSERT, UPDATE, DELETE ON catalog.categories, catalog.products, catalog.tags, catalog.product_tags TO product_manager;
GRANT SELECT ON catalog.categories, catalog.products, catalog.tags, catalog.product_tags TO product_manager;
ALTER TABLE sales.customers OWNER TO order_manager;
ALTER TABLE sales.orders OWNER TO order_manager;
ALTER TABLE sales.order_items OWNER TO order_manager;
ALTER TABLE sales.payments OWNER TO order_manager;
ALTER TABLE catalog.categories OWNER TO product_manager;
ALTER TABLE catalog.products OWNER TO product_manager;
ALTER TABLE catalog.tags OWNER TO product_manager;
ALTER TABLE catalog.product_tags OWNER TO product_manager;