DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(20),
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  street_address VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  customer_type VARCHAR(50)
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  category VARCHAR(100),
  unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
  cost_price NUMERIC(12, 2) CHECK (cost_price >= 0),
  supplier_id INTEGER,
  weight_kg NUMERIC(10, 3),
  dimensions_length_cm NUMERIC(10, 2),
  dimensions_width_cm NUMERIC(10, 2),
  dimensions_height_cm NUMERIC(10, 2),
  is_available BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  reorder_level INTEGER DEFAULT 10,
  lead_time_days INTEGER DEFAULT 7
);

CREATE TABLE inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
  quantity_reserved INTEGER NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
  warehouse_location VARCHAR(100),
  last_stock_check TIMESTAMP,
  minimum_stock_level INTEGER DEFAULT 5,
  maximum_stock_level INTEGER DEFAULT 1000,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_product_inventory UNIQUE (product_id)
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  promised_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50),
  discount_percentage NUMERIC(5, 2) DEFAULT 0 CHECK (discount_percentage >= 0 AND discount_percentage <= 100),
  tax_amount NUMERIC(15, 2) DEFAULT 0 CHECK (tax_amount >= 0),
  shipping_method VARCHAR(50),
  tracking_number VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
  line_discount_percentage NUMERIC(5, 2) DEFAULT 0 CHECK (line_discount_percentage >= 0 AND line_discount_percentage <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_order_product UNIQUE (order_id, product_id)
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_session_id VARCHAR(255)
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_country_city ON customers(country, city);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_code ON products(product_code);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_location ON inventory(warehouse_location);
CREATE INDEX idx_audit_log_table ON audit_log(table_name);
CREATE INDEX idx_audit_log_timestamp ON audit_log(changed_at);

CREATE ROLE app_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE ROLE app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE ROLE app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON inventory TO app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_admin;
GRANT SELECT, INSERT, UPDATE ON inventory TO app_admin;
GRANT SELECT, INSERT ON audit_log TO app_admin;

GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON inventory TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_admin;