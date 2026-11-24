DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS inventory_history CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  street_address VARCHAR(255),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  customer_since TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_purchase_date TIMESTAMP,
  total_spent NUMERIC(12, 2) DEFAULT 0.00,
  loyalty_points INTEGER DEFAULT 0,
  is_premium BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
  description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL,
  cost_price NUMERIC(10, 2),
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  supplier_name VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  required_date TIMESTAMP,
  shipped_date TIMESTAMP,
  ship_address VARCHAR(255),
  ship_city VARCHAR(100),
  ship_state_province VARCHAR(100),
  ship_postal_code VARCHAR(20),
  ship_country VARCHAR(100),
  shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
  order_status VARCHAR(50) DEFAULT 'PENDING',
  total_amount NUMERIC(12, 2) DEFAULT 0.00,
  notes TEXT,
  created_by VARCHAR(100) DEFAULT CURRENT_USER
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
  product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
  quantity INTEGER NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL,
  discount_percent NUMERIC(5, 2) DEFAULT 0.00,
  line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price * (1 - discount_percent / 100)) STORED
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(100) DEFAULT CURRENT_USER,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  operation_duration_ms INTEGER
);

CREATE TABLE inventory_history (
  history_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
  previous_quantity INTEGER,
  current_quantity INTEGER,
  transaction_type VARCHAR(50),
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  reference_order_id INTEGER REFERENCES orders(order_id) ON DELETE SET NULL,
  notes VARCHAR(500),
  recorded_by VARCHAR(100) DEFAULT CURRENT_USER
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_created_since ON customers(customer_since);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_log_table ON audit_log(table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);
CREATE INDEX idx_inventory_product ON inventory_history(product_id);
CREATE INDEX idx_inventory_date ON inventory_history(transaction_date);

GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_log TO app_user;
GRANT SELECT, INSERT ON inventory_history TO app_user;

GRANT USAGE ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE ON SEQUENCE order_items_order_item_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_log_audit_id_seq TO app_user;
GRANT USAGE ON SEQUENCE inventory_history_history_id_seq TO app_user;

GRANT SELECT ON categories TO readonly_user;
GRANT SELECT ON customers TO readonly_user;
GRANT SELECT ON products TO readonly_user;
GRANT SELECT ON orders TO readonly_user;
GRANT SELECT ON order_items TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;
GRANT SELECT ON inventory_history TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Electronic devices and accessories');
INSERT INTO categories (category_name, description) VALUES ('Clothing', 'Apparel and fashion items');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Physical and educational books');

COMMIT;