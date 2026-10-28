CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TYPE order_status AS ENUM ('pending','shipped','delivered','cancelled');
CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  sku TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL
);
CREATE TABLE product_categories (
  product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  PRIMARY KEY (product_id, category_id)
);
CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  order_date DATE NOT NULL DEFAULT CURRENT_DATE,
  status order_status NOT NULL DEFAULT 'pending',
  total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0)
);
CREATE TABLE order_items (
  order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY (order_id, product_id)
);
CREATE TABLE inventory (
  product_id INTEGER PRIMARY KEY REFERENCES products(id) ON DELETE CASCADE,
  quantity INTEGER NOT NULL DEFAULT 0,
  last_updated TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE payments (
  id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
  payment_date TIMESTAMPTZ NOT NULL DEFAULT now(),
  method TEXT NOT NULL
);
CREATE TABLE staff (
  id SERIAL PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  hashed_password TEXT NOT NULL,
  full_name TEXT,
  role TEXT NOT NULL,
  hired_at DATE NOT NULL DEFAULT CURRENT_DATE,
  last_login TIMESTAMPTZ
);
CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  action_time TIMESTAMPTZ NOT NULL DEFAULT now(),
  user_name TEXT NOT NULL,
  action TEXT NOT NULL,
  details JSON
);
ALTER TABLE customers OWNER TO admin_user;
ALTER TABLE products OWNER TO admin_user;
ALTER TABLE categories OWNER TO admin_user;
ALTER TABLE product_categories OWNER TO admin_user;
ALTER TABLE orders OWNER TO admin_user;
ALTER TABLE order_items OWNER TO admin_user;
ALTER TABLE inventory OWNER TO admin_user;
ALTER TABLE payments OWNER TO admin_user;
ALTER TABLE staff OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;
GRANT ALL PRIVILEGES ON TABLE customers, products, categories, product_categories, orders, order_items, inventory, payments, staff, audit_logs TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers, products, orders, order_items, inventory, payments, staff TO app_user;
GRANT SELECT ON TABLE customers, products, orders, order_items, inventory, payments, staff, audit_logs TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO app_user, reporting_user;
GRANT USAGE ON TYPE order_status TO app_user, reporting_user;