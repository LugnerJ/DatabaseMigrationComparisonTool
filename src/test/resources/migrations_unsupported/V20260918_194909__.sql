DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS report_viewer;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE TABLE customers (
  customer_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL,
  country VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id BIGINT NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  ip_address VARCHAR(50)
);

CREATE TABLE product_categories (
  category_id BIGSERIAL PRIMARY KEY,
  category_name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT,
  parent_category_id BIGINT REFERENCES product_categories(category_id),
  is_active BOOLEAN DEFAULT TRUE NOT NULL,
  display_order INTEGER DEFAULT 0 NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
  product_id BIGSERIAL PRIMARY KEY,
  product_name VARCHAR(200) NOT NULL,
  category_id BIGINT NOT NULL REFERENCES product_categories(category_id),
  sku VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  unit_price NUMERIC(12, 2) NOT NULL,
  cost_price NUMERIC(12, 2),
  is_available BOOLEAN DEFAULT TRUE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  supplier_id BIGINT,
  tax_percentage NUMERIC(5, 2) DEFAULT 0,
  weight_kg NUMERIC(8, 3)
);

CREATE TABLE inventory (
  inventory_id BIGSERIAL PRIMARY KEY,
  product_id BIGINT NOT NULL UNIQUE REFERENCES products(product_id),
  quantity_on_hand BIGINT DEFAULT 0 NOT NULL,
  quantity_reserved BIGINT DEFAULT 0 NOT NULL,
  quantity_available BIGINT GENERATED ALWAYS AS (quantity_on_hand - quantity_reserved) STORED,
  reorder_level BIGINT DEFAULT 10 NOT NULL,
  reorder_quantity BIGINT DEFAULT 50 NOT NULL,
  last_restock_date TIMESTAMP,
  last_inventory_check TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  warehouse_location VARCHAR(100)
);

CREATE TABLE orders (
  order_id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  required_delivery_date DATE,
  actual_delivery_date DATE,
  order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
  total_amount NUMERIC(14, 2) NOT NULL,
  tax_amount NUMERIC(12, 2) DEFAULT 0,
  shipping_address_street VARCHAR(255),
  shipping_address_city VARCHAR(100),
  shipping_address_state VARCHAR(100),
  shipping_address_postal_code VARCHAR(20),
  shipping_address_country VARCHAR(100),
  notes TEXT,
  created_by VARCHAR(255),
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
  order_item_id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(order_id),
  product_id BIGINT NOT NULL REFERENCES products(product_id),
  quantity_ordered BIGINT NOT NULL,
  unit_price NUMERIC(12, 2) NOT NULL,
  line_discount_percentage NUMERIC(5, 2) DEFAULT 0,
  line_discount_amount NUMERIC(12, 2) DEFAULT 0,
  line_total NUMERIC(14, 2) GENERATED ALWAYS AS ((quantity_ordered * unit_price) - COALESCE(line_discount_amount, 0)) STORED,
  received_quantity BIGINT DEFAULT 0,
  line_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
  notes TEXT
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_created_at ON customers(created_at);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_product_categories_parent ON product_categories(parent_category_id);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO report_viewer;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON inventory TO app_user;
GRANT SELECT ON product_categories TO app_user;

GRANT SELECT, INSERT, UPDATE ON customers_customer_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders_order_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items_order_item_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON products_product_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON product_categories_category_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON inventory_inventory_id_seq TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs_audit_id_seq TO app_user;

GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON products TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON inventory TO app_admin;
GRANT ALL PRIVILEGES ON product_categories TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON customers_customer_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON orders_order_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON order_items_order_item_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON products_product_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON product_categories_category_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON inventory_inventory_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs_audit_id_seq TO app_admin;

GRANT SELECT ON customers TO report_viewer;
GRANT SELECT ON products TO report_viewer;
GRANT SELECT ON orders TO report_viewer;
GRANT SELECT ON order_items TO report_viewer;
GRANT SELECT ON inventory TO report_viewer;
GRANT SELECT ON product_categories TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;

ALTER TABLE customers OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE order_items OWNER TO app_admin;
ALTER TABLE inventory OWNER TO app_admin;
ALTER TABLE product_categories OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO product_categories (category_name, description, display_order) VALUES
('Electronics', 'Electronic devices and equipment', 1),
('Clothing', 'Apparel and fashion items', 2),
('Food & Beverages', 'Consumable food and drink products', 3),
('Home & Garden', 'Household and gardening supplies', 4);

INSERT INTO products (product_name, category_id, sku, description, unit_price, cost_price, tax_percentage, weight_kg) VALUES
('Laptop Computer Pro', 1, 'ELEC-001-LP', 'High-performance business laptop with 16GB RAM', 1299.99, 850.00, 10.00, 2.5),
('USB-C Cable 2M', 1, 'ELEC-001-USB', 'Durable USB-C charging and data cable', 24.99, 5.50, 10.00, 0.05),
('Cotton T-Shirt Blue', 2, 'CLTH-001-TSHIRT', 'Premium quality cotton t-shirt in blue color', 29.99, 8.00, 5.00, 0.25),
('Organic Coffee Beans 1kg', 3, 'FOOD-001-COFFEE', 'Single-origin organic arabica coffee beans', 19.99, 6.00, 5.00, 1.0);

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, reorder_quantity, warehouse_location) VALUES
(1, 45, 5, 20, 'Warehouse A - Shelf 12'),
(2, 250, 50, 200, 'Warehouse B - Shelf 5'),
(3, 120, 20, 100, 'Warehouse A - Shelf 8'),
(4, 80, 15, 50, 'Warehouse B - Shelf 3');

INSERT INTO customers (first_name, last_name, email, phone, country, state_province, postal_code) VALUES
('John', 'Anderson', 'john.anderson@email.com', '+1-555-0101', 'United States', 'California', '90210'),
('Sarah', 'Mitchell', 'sarah.mitchell@email.com', '+1-555-0102', 'United States', 'Texas', '75001'),
('Michael', 'Thompson', 'michael.thompson@email.com', '+1-555-0103', 'Canada', 'Ontario', 'M5V 3A8'),
('Emily', 'Garcia', 'emily.garcia@email.com', '+1-555-0104', 'United States', 'Florida', '33101');