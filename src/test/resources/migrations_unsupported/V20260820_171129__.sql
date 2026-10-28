DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS product_reviews CASCADE;
DROP TABLE IF EXISTS inventory_transactions CASCADE;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS analytics_user;
DROP ROLE IF EXISTS readonly_user;

CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  street_address VARCHAR(255),
  customer_status VARCHAR(50) DEFAULT 'active',
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  total_purchases DECIMAL(12, 2) DEFAULT 0.00,
  loyalty_points INT DEFAULT 0,
  preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  category_id INT NOT NULL REFERENCES categories(category_id),
  sku VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  unit_price DECIMAL(10, 2) NOT NULL,
  cost_price DECIMAL(10, 2),
  quantity_in_stock INT DEFAULT 0,
  reorder_level INT DEFAULT 10,
  supplier_name VARCHAR(255),
  product_status VARCHAR(50) DEFAULT 'available',
  is_discontinued BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  weight_kg DECIMAL(8, 3),
  dimensions_cm VARCHAR(50)
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  order_status VARCHAR(50) DEFAULT 'pending',
  total_amount DECIMAL(12, 2) NOT NULL,
  tax_amount DECIMAL(10, 2) DEFAULT 0.00,
  shipping_cost DECIMAL(10, 2) DEFAULT 0.00,
  discount_applied DECIMAL(10, 2) DEFAULT 0.00,
  payment_method VARCHAR(50),
  shipping_address VARCHAR(500),
  delivery_date TIMESTAMP,
  notes TEXT,
  order_priority VARCHAR(20) DEFAULT 'normal',
  tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INT NOT NULL REFERENCES orders(order_id),
  product_id INT NOT NULL REFERENCES products(product_id),
  quantity_ordered INT NOT NULL,
  unit_price_at_purchase DECIMAL(10, 2) NOT NULL,
  line_total DECIMAL(12, 2) GENERATED ALWAYS AS (quantity_ordered * unit_price_at_purchase) STORED,
  discount_percentage DECIMAL(5, 2) DEFAULT 0.00,
  item_notes TEXT
);

CREATE TABLE product_reviews (
  review_id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES products(product_id),
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  rating INT NOT NULL,
  review_title VARCHAR(255),
  review_text TEXT,
  is_verified_purchase BOOLEAN DEFAULT FALSE,
  helpful_count INT DEFAULT 0,
  review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_transactions (
  transaction_id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES products(product_id),
  transaction_type VARCHAR(50) NOT NULL,
  quantity_change INT NOT NULL,
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  reference_document VARCHAR(100),
  transaction_notes TEXT,
  performed_by VARCHAR(100)
);

CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  session_start TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  session_end TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  session_status VARCHAR(20) DEFAULT 'active',
  activity_count INT DEFAULT 0
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INT NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(100),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  change_reason TEXT
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_status ON customers(customer_status);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_reviews_product ON product_reviews(product_id);
CREATE INDEX idx_reviews_customer ON product_reviews(customer_id);
CREATE INDEX idx_inventory_product ON inventory_transactions(product_id);
CREATE INDEX idx_audit_table_action ON audit_logs(table_name, action_type);
CREATE INDEX idx_sessions_customer ON user_sessions(customer_id);

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO analytics_user;

GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO analytics_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO analytics_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_admin;

COMMIT;