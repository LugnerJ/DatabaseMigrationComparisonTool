DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analytics_user;
DROP ROLE IF EXISTS admin_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO analytics_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS payment_transactions CASCADE;

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  location_city VARCHAR(100),
  location_state VARCHAR(50),
  location_country VARCHAR(100),
  budget_allocated NUMERIC(15,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) UNIQUE,
  employee_phone VARCHAR(20),
  hire_date DATE,
  department_id BIGINT REFERENCES departments(department_id),
  salary NUMERIC(12,2),
  employment_status VARCHAR(50) DEFAULT 'active',
  manager_id BIGINT REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
  customer_id BIGSERIAL PRIMARY KEY,
  customer_first_name VARCHAR(100) NOT NULL,
  customer_last_name VARCHAR(100) NOT NULL,
  customer_email VARCHAR(255) UNIQUE NOT NULL,
  customer_phone VARCHAR(20),
  billing_street_address VARCHAR(255),
  billing_city VARCHAR(100),
  billing_state_province VARCHAR(50),
  billing_postal_code VARCHAR(20),
  billing_country VARCHAR(100),
  shipping_street_address VARCHAR(255),
  shipping_city VARCHAR(100),
  shipping_state_province VARCHAR(50),
  shipping_postal_code VARCHAR(20),
  shipping_country VARCHAR(100),
  customer_tier VARCHAR(50) DEFAULT 'standard',
  total_lifetime_purchases NUMERIC(15,2) DEFAULT 0.00,
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_purchase_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE categories (
  category_id BIGSERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id BIGINT REFERENCES categories(category_id),
  display_order INTEGER,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id BIGSERIAL PRIMARY KEY,
  product_sku VARCHAR(50) NOT NULL UNIQUE,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  category_id BIGINT NOT NULL REFERENCES categories(category_id),
  unit_price NUMERIC(12,2) NOT NULL,
  cost_price NUMERIC(12,2),
  supplier_name VARCHAR(255),
  supplier_country VARCHAR(100),
  product_weight_kg NUMERIC(8,3),
  dimensions_length_cm NUMERIC(8,2),
  dimensions_width_cm NUMERIC(8,2),
  dimensions_height_cm NUMERIC(8,2),
  product_color VARCHAR(100),
  material_composition VARCHAR(255),
  warranty_months INTEGER,
  is_available BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
  inventory_id BIGSERIAL PRIMARY KEY,
  product_id BIGINT NOT NULL REFERENCES products(product_id),
  warehouse_location VARCHAR(100),
  quantity_on_hand BIGINT DEFAULT 0,
  quantity_reserved BIGINT DEFAULT 0,
  reorder_point BIGINT DEFAULT 50,
  reorder_quantity BIGINT DEFAULT 200,
  last_stock_check TIMESTAMP,
  last_restock_date TIMESTAMP,
  inventory_status VARCHAR(50) DEFAULT 'in_stock',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id BIGSERIAL PRIMARY KEY,
  order_number VARCHAR(50) NOT NULL UNIQUE,
  customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  required_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50) DEFAULT 'pending',
  shipping_method VARCHAR(100),
  tracking_number VARCHAR(100),
  delivery_address_street VARCHAR(255),
  delivery_address_city VARCHAR(100),
  delivery_address_state VARCHAR(50),
  delivery_address_postal_code VARCHAR(20),
  delivery_address_country VARCHAR(100),
  subtotal_amount NUMERIC(15,2),
  tax_amount NUMERIC(15,2),
  shipping_cost NUMERIC(12,2),
  discount_percentage NUMERIC(5,2) DEFAULT 0.00,
  discount_amount NUMERIC(15,2) DEFAULT 0.00,
  total_order_amount NUMERIC(15,2),
  payment_method VARCHAR(50),
  payment_status VARCHAR(50) DEFAULT 'pending',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(order_id),
  product_id BIGINT NOT NULL REFERENCES products(product_id),
  quantity_ordered BIGINT NOT NULL,
  unit_price_at_purchase NUMERIC(12,2) NOT NULL,
  line_discount_percentage NUMERIC(5,2) DEFAULT 0.00,
  line_discount_amount NUMERIC(12,2) DEFAULT 0.00,
  line_item_total NUMERIC(15,2),
  item_status VARCHAR(50) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
  transaction_id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(order_id),
  customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
  transaction_amount NUMERIC(15,2) NOT NULL,
  transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  transaction_type VARCHAR(50),
  payment_method VARCHAR(100),
  payment_provider VARCHAR(100),
  transaction_reference_number VARCHAR(100) UNIQUE,
  transaction_status VARCHAR(50) DEFAULT 'pending',
  authorization_code VARCHAR(100),
  response_message TEXT,
  processed_at TIMESTAMP,
  settled_at TIMESTAMP,
  reversal_date TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id BIGINT NOT NULL,
  old_values JSONB,
  new_values JSONB,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address_origin VARCHAR(45),
  user_agent_string TEXT
);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_product_sku ON products(product_sku);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_inventory_warehouse_location ON inventory(warehouse_location);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_customers_email ON customers(customer_email);
CREATE INDEX idx_customers_customer_tier ON customers(customer_tier);
CREATE INDEX idx_payment_transactions_order_id ON payment_transactions(order_id);
CREATE INDEX idx_payment_transactions_customer_id ON payment_transactions(customer_id);
CREATE INDEX idx_payment_transactions_transaction_date ON payment_transactions(transaction_date);
CREATE INDEX idx_audit_logs_table_name_operation ON audit_logs(table_name, operation_type);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);

INSERT INTO departments (department_name, location_city, location_country, budget_allocated) 
VALUES 
  ('Sales and Marketing', 'New York', 'United States', 500000.00),
  ('Operations and Logistics', 'Los Angeles', 'United States', 750000.00),
  ('Information Technology', 'San Francisco', 'United States', 1000000.00),
  ('Human Resources', 'Chicago', 'United States', 300000.00),
  ('Finance and Accounting', 'Boston', 'United States', 450000.00);

INSERT INTO categories (category_name, category_description, display_order, is_active)
VALUES
  ('Electronics', 'Electronic devices and accessories', 1, TRUE),
  ('Clothing', 'Apparel and fashion items', 2, TRUE),
  ('Home and Garden', 'Home furnishings and garden supplies', 3, TRUE),
  ('Sports and Outdoors', 'Sporting equipment and outdoor gear', 4, TRUE),
  ('Books and Media', 'Books, movies, and digital media', 5, TRUE)