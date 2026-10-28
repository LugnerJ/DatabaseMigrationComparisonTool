DROP SCHEMA IF EXISTS e_commerce CASCADE;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS app_user;
CREATE SCHEMA IF NOT EXISTS e_commerce;
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE e_commerce.customers (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);
CREATE TABLE e_commerce.categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE e_commerce.products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES e_commerce.categories(id) ON DELETE RESTRICT,
  price NUMERIC(10,2) NOT NULL,
  stock INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);
CREATE TABLE e_commerce.orders (
  id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES e_commerce.customers(id) ON DELETE CASCADE,
  total NUMERIC(12,2) NOT NULL,
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);
CREATE TABLE e_commerce.order_items (
  id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES e_commerce.orders(id) ON DELETE CASCADE,
  product_id INTEGER NOT NULL REFERENCES e_commerce.products(id) ON DELETE RESTRICT,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10,2) NOT NULL,
  total_price NUMERIC(12,2) NOT NULL CHECK (total_price = quantity * unit_price)
);
CREATE TABLE e_commerce.payments (
  id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES e_commerce.orders(id) ON DELETE CASCADE,
  amount NUMERIC(12,2) NOT NULL,
  method VARCHAR(50) NOT NULL,
  paid_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);
CREATE INDEX idx_orders_created_at ON e_commerce.orders (created_at);
CREATE INDEX idx_products_category ON e_commerce.products (category_id);
GRANT USAGE ON SCHEMA e_commerce TO app_user;
GRANT USAGE ON SCHEMA e_commerce TO readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA e_commerce TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA e_commerce TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA e_commerce TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA e_commerce TO readonly_user