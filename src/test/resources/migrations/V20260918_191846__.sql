DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS inventory_logs CASCADE;
DROP TABLE IF EXISTS audit_trail CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(20),
  address VARCHAR(500),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  customer_status VARCHAR(50) DEFAULT 'active',
  total_spent NUMERIC(12, 2) DEFAULT 0.00,
  loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  description TEXT,
  category VARCHAR(100),
  unit_price NUMERIC(10, 2) NOT NULL,
  cost_price NUMERIC(10, 2),
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  supplier_id INTEGER,
  manufacturer VARCHAR(255),
  sku VARCHAR(100) UNIQUE,
  barcode VARCHAR(100) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_restocked TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  weight_kg NUMERIC(8, 3),
  dimensions_cm VARCHAR(100)
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  required_date TIMESTAMP,
  shipped_date TIMESTAMP,
  delivery_date TIMESTAMP,
  order_status VARCHAR(50) DEFAULT 'pending',
  total_amount NUMERIC(12, 2) DEFAULT 0.00,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  tax_amount NUMERIC(10, 2) DEFAULT 0.00,
  shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
  payment_method VARCHAR(50),
  notes TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10, 2) NOT NULL,
  line_discount NUMERIC(5, 2) DEFAULT 0.00,
  line_total NUMERIC(12, 2) GENERATED ALWAYS AS (
    (quantity * unit_price) - ((quantity * unit_price) * (line_discount / 100.0))
  ) STORED,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
  log_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  transaction_type VARCHAR(50) NOT NULL,
  quantity_change INTEGER NOT NULL,
  previous_quantity INTEGER,
  new_quantity INTEGER,
  reference_order_id INTEGER REFERENCES orders(order_id),
  notes VARCHAR(500),
  created_by VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  warehouse_location VARCHAR(100),
  batch_number VARCHAR(100)
);

CREATE TABLE audit_trail (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(50) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  user_name VARCHAR(100),
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  session_id VARCHAR(255)
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_country ON customers(country);
CREATE INDEX idx_customers_created_at ON customers(created_at);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_is_active ON products(is_active);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_order_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_logs_product_id ON inventory_logs(product_id);
CREATE INDEX idx_inventory_logs_created_at ON inventory_logs(created_at);
CREATE INDEX idx_audit_trail_table_name ON audit_trail(table_name);
CREATE INDEX idx_audit_trail_operation_timestamp ON audit_trail(operation_timestamp);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO app_user;
GRANT SELECT ON audit_trail TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON customers TO readonly_user;
GRANT SELECT ON products TO readonly_user;
GRANT SELECT ON orders TO readonly_user;
GRANT SELECT ON order_items TO readonly_user;
GRANT SELECT ON inventory_logs TO readonly_user;
GRANT SELECT ON audit_trail TO readonly_user;

GRANT ALL PRIVILEGES ON customers TO admin_user;
GRANT ALL PRIVILEGES ON products TO admin_user;
GRANT ALL PRIVILEGES ON orders TO admin_user;
GRANT ALL PRIVILEGES ON order_items TO admin_user;
GRANT ALL PRIVILEGES ON inventory_logs TO admin_user;
GRANT ALL PRIVILEGES ON audit_trail TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER TABLE customers OWNER TO admin_user;
ALTER TABLE products OWNER TO admin_user;
ALTER TABLE orders OWNER TO admin_user;
ALTER TABLE order_items OWNER TO admin_user;
ALTER TABLE inventory_logs OWNER TO admin_user;
ALTER TABLE audit_trail OWNER TO admin_user;

INSERT INTO customers (first_name, last_name, email, phone, city, country, customer_status) VALUES ('John', 'Smith', 'john.smith@example.com', '+1-555-0101', 'New York', 'United States', 'active');
INSERT INTO customers (first_name, last_name, email, phone, city, country, customer_status) VALUES ('Jane', 'Doe', 'jane.doe@example.com', '+1-555-0102', 'Los Angeles', 'United States', 'active');
INSERT INTO customers (first_name, last_name, email, phone, city, country, customer_status) VALUES ('Robert', 'Johnson', 'robert.johnson@example.com', '+1-555-0103', 'Chicago', 'United States', 'premium');

INSERT INTO products (product_name, description, category, unit_price, cost_price, stock_quantity, sku, is_active) VALUES ('Laptop Pro 15', 'High-performance laptop with 16GB RAM and 512GB SSD', 'Electronics', 1299.99, 850.00, 45, 'SKU-001', TRUE);
INSERT INTO products (product_name, description, category, unit_price, cost_price, stock_quantity, sku, is_active) VALUES ('Wireless Mouse', 'Ergonomic wireless mouse with 2.4GHz receiver', 'Accessories', 29.99, 12.00, 250, 'SKU-002', TRUE);
INSERT INTO products (product_name, description, category, unit_price, cost_price, stock_quantity, sku, is_active) VALUES ('USB-C Cable', 'Durable 2-meter USB-C charging and data cable', 'Cables', 14.99, 3.50, 500, 'SKU-003', TRUE);
INSERT INTO products (product_name, description, category, unit_price, cost_price, stock_quantity, sku, is_active) VALUES ('Monitor 4K', '27-inch 4K ultra-high definition monitor', 'Electronics', 599.99, 350.00, 30, 'SKU-004', TRUE);

INSERT INTO orders (customer_id, order_date, required_date, order_status, payment_method) VALUES (1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '7 days', 'pending', 'credit_card');
INSERT INTO orders (customer_id, order_date, required_date, shipped_date, order_status, payment_method) VALUES (2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP - INTERVAL '3 days', 'shipped', 'debit_card');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1299.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_discount) VALUES (1, 2, 2, 29.99, 10.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 5, 14.99);

INSERT INTO inventory_logs (product_id, transaction_type, quantity_change, previous_quantity, new_quantity, notes, created_by) VALUES (1, 'sale', -1, 46, 45, 'Sold via order #1', 'app_user');
INSERT INTO inventory_logs (product_id, transaction_type, quantity_change, previous_quantity, new_quantity, notes, created_by) VALUES (2, 'sale', -2, 252, 250, 'Sold via order #1', 'app_user');
INSERT INTO inventory_logs (product_id, transaction_type, quantity_change, previous_quantity, new_quantity, notes, created_by) VALUES (3, 'sale', -5, 505, 500, 'Sold via order #2', 'app_user');