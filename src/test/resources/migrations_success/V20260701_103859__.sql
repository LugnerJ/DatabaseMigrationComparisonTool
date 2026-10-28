CREATE USER admin WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER customer WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH ENCRYPTED PASSWORD 'iAmAHighlySecure!Password!1';
DROP SCHEMA IF EXISTS sales CASCADE;
CREATE SCHEMA sales;
DROP SCHEMA IF EXISTS accounting CASCADE;
CREATE SCHEMA accounting;
CREATE TABLE sales.customers (
  customer_id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE TABLE sales.products (
  product_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  price NUMERIC(12,2) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE TABLE sales.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES sales.customers(customer_id) ON DELETE CASCADE,
  order_date TIMESTAMPTZ DEFAULT NOW(),
  status TEXT NOT NULL DEFAULT 'pending',
  total_amount NUMERIC(12,2) NOT NULL DEFAULT 0
);
CREATE TABLE sales.order_items (
  order_id INTEGER NOT NULL REFERENCES sales.orders(order_id) ON DELETE CASCADE,
  product_id INTEGER NOT NULL REFERENCES sales.products(product_id) ON DELETE RESTRICT,
  quantity INTEGER NOT NULL DEFAULT 1,
  unit_price NUMERIC(12,2) NOT NULL,
  PRIMARY KEY (order_id, product_id)
);
CREATE TABLE accounting.invoices (
  invoice_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES sales.orders(order_id) ON DELETE CASCADE,
  invoice_date TIMESTAMPTZ DEFAULT NOW(),
  amount_due NUMERIC(12,2) NOT NULL,
  paid BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE TABLE accounting.payments (
  payment_id SERIAL PRIMARY KEY,
  invoice_id INTEGER NOT NULL REFERENCES accounting.invoices(invoice_id) ON DELETE CASCADE,
  payment_date TIMESTAMPTZ DEFAULT NOW(),
  amount_paid NUMERIC(12,2) NOT NULL,
  method TEXT NOT NULL
);
CREATE INDEX idx_orders_customer_id ON sales.orders(customer_id);
CREATE INDEX idx_order_items_product_id ON sales.order_items(product_id);
CREATE INDEX idx_invoices_order_id ON accounting.invoices(order_id);
REVOKE ALL ON SCHEMA sales FROM PUBLIC;
REVOKE ALL ON SCHEMA accounting FROM PUBLIC;
GRANT USAGE ON SCHEMA sales TO admin, customer, readonly_user;
GRANT USAGE ON SCHEMA accounting TO admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales.customers, sales.products, sales.orders, sales.order_items TO admin;
GRANT SELECT ON sales.products TO customer, readonly_user;
GRANT SELECT, INSERT ON sales.orders, sales.order_items TO customer;
GRANT SELECT ON sales.orders, sales.order_items, sales.customers TO readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON accounting.invoices, accounting.payments TO admin