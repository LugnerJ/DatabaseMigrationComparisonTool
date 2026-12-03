CREATE ROLE app_admin;
CREATE ROLE app_user;
CREATE ROLE app_readonly;
CREATE USER admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_admin TO admin_user;
CREATE USER user_01 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user TO user_01;
CREATE USER reader_01 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_readonly TO reader_01;
CREATE SCHEMA sales;
CREATE TABLE sales.customers (
  id BIGINT  PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sales.products (
  id BIGINT  PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  price NUMERIC(12,2) NOT NULL CHECK (price > 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sales.orders (
  id BIGINT  PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES sales.customers(id) ON DELETE RESTRICT,
  order_date TIMESTAMPTZ NOT NULL DEFAULT now(),
  status TEXT NOT NULL CHECK (status IN ('pending','processing','completed','cancelled')),
  total_amount NUMERIC(14,2) NOT NULL DEFAULT 0
);
CREATE TABLE sales.order_items (
  order_id BIGINT NOT NULL REFERENCES sales.orders(id) ON DELETE CASCADE,
  product_id BIGINT NOT NULL REFERENCES sales.products(id) ON DELETE RESTRICT,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0),
  PRIMARY KEY (order_id, product_id)
);
CREATE INDEX idx_orders_customer ON sales.orders(customer_id);
CREATE INDEX idx_order_items_product ON sales.order_items(product_id);
GRANT USAGE ON SCHEMA sales TO app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.customers, sales.products, sales.orders, sales.order_items TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA sales TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA sales TO app_user;