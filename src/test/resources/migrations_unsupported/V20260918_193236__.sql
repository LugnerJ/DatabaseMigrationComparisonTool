DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory_tracking CASCADE;
DROP TABLE IF EXISTS supplier_contracts CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE warehouses (
  warehouse_id SERIAL PRIMARY KEY,
  warehouse_name VARCHAR(255) NOT NULL UNIQUE,
  location_city VARCHAR(100) NOT NULL,
  location_state VARCHAR(100) NOT NULL,
  location_country VARCHAR(100) NOT NULL,
  capacity_units INTEGER NOT NULL CHECK (capacity_units > 0),
  manager_name VARCHAR(255),
  contact_phone VARCHAR(20),
  email_address VARCHAR(255),
  established_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES categories(category_id),
  display_order INTEGER DEFAULT 0,
  is_visible BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES categories(category_id),
  sku VARCHAR(50) NOT NULL UNIQUE,
  unit_price DECIMAL(12, 2) NOT NULL CHECK (unit_price >= 0),
  cost_price DECIMAL(12, 2) NOT NULL CHECK (cost_price >= 0),
  description TEXT,
  manufacturer VARCHAR(255),
  warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
  reorder_level INTEGER DEFAULT 10 CHECK (reorder_level >= 0),
  is_discontinued BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  billing_street VARCHAR(255),
  billing_city VARCHAR(100),
  billing_state VARCHAR(100),
  billing_postal_code VARCHAR(20),
  billing_country VARCHAR(100),
  shipping_street VARCHAR(255),
  shipping_city VARCHAR(100),
  shipping_state VARCHAR(100),
  shipping_postal_code VARCHAR(20),
  shipping_country VARCHAR(100),
  customer_type VARCHAR(50),
  credit_limit DECIMAL(12, 2),
  total_purchases DECIMAL(15, 2) DEFAULT 0,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  order_number VARCHAR(50) UNIQUE NOT NULL,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  required_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50) DEFAULT 'PENDING',
  shipping_method VARCHAR(100),
  tracking_number VARCHAR(100),
  subtotal_amount DECIMAL(15, 2) NOT NULL CHECK (subtotal_amount >= 0),
  tax_amount DECIMAL(15, 2) NOT NULL CHECK (tax_amount >= 0),
  shipping_cost DECIMAL(15, 2) NOT NULL CHECK (shipping_cost >= 0),
  discount_amount DECIMAL(15, 2) DEFAULT 0 CHECK (discount_amount >= 0),
  total_amount DECIMAL(15, 2) NOT NULL CHECK (total_amount >= 0),
  payment_method VARCHAR(50),
  payment_status VARCHAR(50) DEFAULT 'UNPAID',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
  unit_price_at_purchase DECIMAL(12, 2) NOT NULL CHECK (unit_price_at_purchase >= 0),
  line_discount_percentage DECIMAL(5, 2) DEFAULT 0 CHECK (line_discount_percentage >= 0 AND line_discount_percentage <= 100),
  line_total_amount DECIMAL(15, 2) NOT NULL CHECK (line_total_amount >= 0),
  fulfillment_status VARCHAR(50) DEFAULT 'PENDING',
  quantity_fulfilled INTEGER DEFAULT 0 CHECK (quantity_fulfilled >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_tracking (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id),
  quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
  quantity_reserved INTEGER DEFAULT 0 CHECK (quantity_reserved >= 0),
  quantity_available INTEGER GENERATED ALWAYS AS (quantity_on_hand - quantity_reserved) STORED,
  last_counted_date DATE,
  last_restock_date DATE,
  minimum_stock_level INTEGER DEFAULT 5 CHECK (minimum_stock_level >= 0),
  maximum_stock_level INTEGER DEFAULT 100 CHECK (maximum_stock_level >= minimum_stock_level),
  reorder_point INTEGER DEFAULT 10 CHECK (reorder_point >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(product_id, warehouse_id)
);

CREATE TABLE supplier_contracts (
  contract_id SERIAL PRIMARY KEY,
  supplier_name VARCHAR(255) NOT NULL,
  contract_number VARCHAR(100) UNIQUE NOT NULL,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  contract_start_date DATE NOT NULL,
  contract_end_date DATE NOT NULL,
  minimum_order_quantity INTEGER NOT NULL CHECK (minimum_order_quantity > 0),
  unit_cost DECIMAL(12, 2) NOT NULL CHECK (unit_cost >= 0),
  payment_terms VARCHAR(100),
  lead_time_days INTEGER DEFAULT 7 CHECK (lead_time_days > 0),
  is_active BOOLEAN DEFAULT TRUE,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  changed_columns TEXT,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_warehouse_id ON products(warehouse_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_inventory_product_warehouse ON inventory_tracking(product_id, warehouse_id);
CREATE INDEX idx_supplier_contracts_product_id ON supplier_contracts(product_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_customers_email ON customers(email_address);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO read_only_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON warehouses TO app_user;
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON inventory_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON supplier_contracts TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT SELECT ON warehouses TO read_only_user;
GRANT SELECT ON categories TO read_only_user;
GRANT SELECT ON products TO read_only_user;
GRANT SELECT ON customers TO read_only_user;
GRANT SELECT ON orders TO read_only_user;
GRANT SELECT ON order_items TO read_only_user;
GRANT SELECT ON inventory_tracking TO read_only_user;
GRANT SELECT ON supplier_contracts TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO read_only_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO read_only_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_user;