DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  street_address VARCHAR(255),
  customer_tier VARCHAR(50) DEFAULT 'bronze',
  total_purchases_amount NUMERIC(12, 2) DEFAULT 0,
  preferred_contact_method VARCHAR(50) DEFAULT 'email',
  notes TEXT
);
CREATE TABLE product_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(150) UNIQUE NOT NULL,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES product_categories(category_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  sku VARCHAR(50) UNIQUE NOT NULL,
  category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
  unit_price NUMERIC(10, 2) NOT NULL,
  cost_price NUMERIC(10, 2) NOT NULL,
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  product_description TEXT,
  manufacturer VARCHAR(150),
  supplier_id INTEGER,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  discontinued_date TIMESTAMP,
  weight_kg NUMERIC(8, 3),
  dimensions_length_cm NUMERIC(8, 2),
  dimensions_width_cm NUMERIC(8, 2),
  dimensions_height_cm NUMERIC(8, 2)
);
CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  estimated_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50) DEFAULT 'pending',
  shipping_address VARCHAR(255) NOT NULL,
  billing_address VARCHAR(255) NOT NULL,
  subtotal_amount NUMERIC(12, 2) NOT NULL,
  tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
  shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0,
  discount_amount NUMERIC(12, 2) DEFAULT 0,
  total_amount NUMERIC(12, 2) NOT NULL,
  payment_method VARCHAR(50) DEFAULT 'credit_card',
  payment_status VARCHAR(50) DEFAULT 'pending',
  notes TEXT,
  tracking_number VARCHAR(100),
  courier_name VARCHAR(100)
);
CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_purchase NUMERIC(10, 2) NOT NULL,
  discount_percent NUMERIC(5, 2) DEFAULT 0,
  line_total NUMERIC(12, 2) NOT NULL,
  item_status VARCHAR(50) DEFAULT 'pending',
  return_reason TEXT,
  return_date TIMESTAMP,
  restocking_fee NUMERIC(10, 2) DEFAULT 0
);
CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(20) NOT NULL,
  record_id INTEGER NOT NULL,
  changed_by VARCHAR(100) NOT NULL,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values JSON,
  new_values JSON,
  ip_address VARCHAR(45),
  user_agent TEXT
);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_registration_date ON customers(registration_date);
CREATE INDEX idx_customers_customer_tier ON customers(customer_tier);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_is_active ON products(is_active);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_orders_payment_status ON orders(payment_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_order_items_item_status ON order_items(item_status);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_user;
GRANT INSERT ON audit_logs TO app_user;
GRANT SELECT ON customers TO readonly_user;
GRANT SELECT ON products TO readonly_user;
GRANT SELECT ON orders TO readonly_user;
GRANT SELECT ON order_items TO readonly_user;
GRANT SELECT ON product_categories TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_user;
INSERT INTO product_categories (category_name, category_description, is_active) VALUES ('Electronics', 'Electronic devices and accessories', TRUE);
INSERT INTO product_categories (category_name, category_description, is_active) VALUES ('Clothing', 'Apparel and fashion items', TRUE);
INSERT INTO product_categories (category_name, category_description, is_active) VALUES ('Books', 'Physical and digital books', TRUE);
INSERT INTO customers (first_name, last_name, email, phone_number, customer_tier, country, city) VALUES ('John', 'Doe', 'john.doe@example.com', '+1234567890', 'gold', 'USA', 'New York');
INSERT INTO customers (first_name, last_name, email, phone_number, customer_tier, country, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '+0987654321', 'silver', 'USA', 'Los Angeles');
INSERT INTO products (product_name, sku, category_id, unit_price, cost_price, stock_quantity, manufacturer) VALUES ('Laptop Pro', 'LAPTOP-001', 1, 1299.99, 799.99, 50, 'TechCorp');
INSERT INTO products (product_name, sku, category_id, unit_price, cost_price, stock_quantity, manufacturer) VALUES ('Wireless Mouse', 'MOUSE-001', 1, 29.99, 12.50, 200, 'TechCorp');