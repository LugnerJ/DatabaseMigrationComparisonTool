DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_developer;
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS business_logic CASCADE;
CREATE SCHEMA business_logic;

DROP SCHEMA IF EXISTS data_warehouse CASCADE;
CREATE SCHEMA data_warehouse;

DROP TABLE IF EXISTS business_logic.customers CASCADE;
CREATE TABLE business_logic.customers (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  customer_tier VARCHAR(50)
);

DROP TABLE IF EXISTS business_logic.products CASCADE;
CREATE TABLE business_logic.products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  product_description TEXT,
  category VARCHAR(100) NOT NULL,
  unit_price NUMERIC(10, 2),
  quantity_in_stock INTEGER,
  reorder_level INTEGER DEFAULT 10,
  supplier_id INTEGER,
  date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_discontinued BOOLEAN DEFAULT FALSE
);

DROP TABLE IF EXISTS business_logic.suppliers CASCADE;
CREATE TABLE business_logic.suppliers (
  supplier_id SERIAL PRIMARY KEY,
  supplier_name VARCHAR(255) NOT NULL,
  contact_person VARCHAR(100),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20),
  supplier_address VARCHAR(500),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  payment_terms VARCHAR(100),
  rating NUMERIC(3, 2),
  is_active BOOLEAN DEFAULT TRUE,
  date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS business_logic.orders CASCADE;
CREATE TABLE business_logic.orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES business_logic.customers(customer_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  required_date DATE,
  shipped_date DATE,
  order_status VARCHAR(50),
  total_amount NUMERIC(12, 2),
  shipping_address VARCHAR(500),
  billing_address VARCHAR(500),
  order_notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS business_logic.order_details CASCADE;
CREATE TABLE business_logic.order_details (
  order_detail_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES business_logic.orders(order_id),
  product_id INTEGER NOT NULL REFERENCES business_logic.products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0,
  date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS data_warehouse.sales_summary CASCADE;
CREATE TABLE data_warehouse.sales_summary (
  summary_id SERIAL PRIMARY KEY,
  summary_date DATE NOT NULL,
  customer_count INTEGER,
  total_orders INTEGER,
  total_revenue NUMERIC(15, 2),
  average_order_value NUMERIC(12, 2),
  top_product_id INTEGER,
  data_refresh_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  fiscal_year INTEGER,
  fiscal_quarter INTEGER
);

DROP TABLE IF EXISTS data_warehouse.customer_analytics CASCADE;
CREATE TABLE data_warehouse.customer_analytics (
  analytics_id SERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  total_purchases INTEGER,
  total_spent NUMERIC(15, 2),
  average_purchase_value NUMERIC(12, 2),
  last_purchase_date DATE,
  days_since_last_purchase INTEGER,
  customer_lifetime_value NUMERIC(15, 2),
  retention_status VARCHAR(50),
  data_last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  segmentation_category VARCHAR(100)
);

DROP TABLE IF EXISTS business_logic.audit_log CASCADE;
CREATE TABLE business_logic.audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50),
  record_id INTEGER,
  changed_columns TEXT,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  session_id UUID,
  source_application VARCHAR(100)
);

GRANT USAGE ON SCHEMA business_logic TO app_admin;
GRANT USAGE ON SCHEMA business_logic TO app_readonly;
GRANT USAGE ON SCHEMA business_logic TO app_developer;
GRANT USAGE ON SCHEMA data_warehouse TO app_admin;
GRANT USAGE ON SCHEMA data_warehouse TO app_readonly;
GRANT USAGE ON SCHEMA data_warehouse TO app_developer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_logic TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_logic TO app_admin;
GRANT ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA business_logic TO app_admin;

GRANT SELECT, INSERT, UPDATE ON business_logic.customers TO app_developer;
GRANT SELECT, INSERT, UPDATE ON business_logic.products TO app_developer;
GRANT SELECT, INSERT, UPDATE ON business_logic.orders TO app_developer;
GRANT SELECT, INSERT, UPDATE ON business_logic.order_details TO app_developer;
GRANT SELECT, INSERT, UPDATE ON business_logic.suppliers TO app_developer;
GRANT SELECT, INSERT, UPDATE ON business_logic.audit_log TO app_developer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_logic TO app_developer;

GRANT SELECT ON ALL TABLES IN SCHEMA business_logic TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA data_warehouse TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA data_warehouse TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA data_warehouse TO app_admin;

GRANT SELECT, INSERT, UPDATE ON data_warehouse.sales_summary TO app_developer;
GRANT SELECT, INSERT, UPDATE ON data_warehouse.customer_analytics TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA data_warehouse TO app_developer;

GRANT SELECT ON ALL TABLES IN SCHEMA data_warehouse TO app_readonly;

CREATE INDEX idx_customers_email ON business_logic.customers(email_address);
CREATE INDEX idx_customers_registration ON business_logic.customers(registration_date);
CREATE INDEX idx_products_category ON business_logic.products(category);
CREATE INDEX idx_orders_customer ON business_logic.orders(customer_id);
CREATE INDEX idx_orders_date ON business_logic.orders(order_date);
CREATE INDEX idx_order_details_order ON business_logic.order_details(order_id);
CREATE INDEX idx_order_details_product ON business_logic.order_details(product_id);
CREATE INDEX idx_suppliers_active ON business_logic.suppliers(is_active);
CREATE INDEX idx_sales_summary_date ON data_warehouse.sales_summary(summary_date);
CREATE INDEX idx_customer_analytics_customer ON data_warehouse.customer_analytics(customer_id);

INSERT INTO business_logic.suppliers (supplier_name, contact_person, contact_email, contact_phone, supplier_address, city, state_province, country, payment_terms, rating, is_active)
VALUES
  ('Global Supplies Inc.', 'Alice Thompson', 'alice@globalsupplies.com', '+1-555-2001', '123 Industrial Ave', 'Chicago', 'IL', 'USA', 'Net 30', 4.75, TRUE),
  ('Premium Products Ltd.', 'Bob Martinez', 'bob@premiumproducts.com', '+1-555-2002', '456 Commerce Blvd', 'Los Angeles', 'CA', 'USA', 'Net 45', 4.50, TRUE),
  ('Quality Enterprises', 'Carol Wilson', 'carol@qualityenterprises.com', '+1-555-2003', '789 Business Park', 'New York', 'NY', 'USA', 'Net 30', 4.25, TRUE);

INSERT INTO business_logic.customers (first_name, last_name, email_address, phone_number, date_of_birth, customer_tier)
VALUES
  ('John', 'Anderson', 'john.anderson@example.com', '+1-555-0101', '1985-03-15', 'Gold'),
  ('Sarah', 'Benjamin', 'sarah.benjamin@example.com', '+1-555-0102', '1990-07-22', 'Silver'),
  ('Michael', 'Chen', 'michael.chen@example.com', '+1-555-0103', '1988-11-08', 'Platinum'),
  ('Emily', 'Davis', 'emily.davis@example.com', '+1-555-0104', '1992-01-30', 'Bronze'),
  ('Robert', 'Edwards', 'robert.edwards@example.com', '+1-555-0105', '1987-05-12', 'Gold');

INSERT INTO business_logic.products (product_name, product_description, category, unit_price, quantity_in_stock, supplier_id, is_discontinued)
VALUES
  ('Professional Wireless Keyboard', 'Ergonomic design with silent mechanical switches for comfortable long-term use', 'Electronics', 89.99, 150, 1, FALSE),
  ('High-Resolution USB Monitor', 'Ultra-wide curved display with exceptional color accuracy and adjustable stand', 'Electronics', 349.99, 45, 2, FALSE),
  ('Stainless Steel Water Bottle', 'Durable insulated container maintaining temperature for up to 24 hours', 'Accessories', 34.99, 500, 1, FALSE),
  ('Premium Desk Lamp', 'LED technology with adjustable brightness and color temperature control settings', 'Furniture', 129.99, 75, 3, FALSE),
  ('Portable USB Hub', 'Seven-port connectivity supporting high-speed data transfer and power delivery', 'Electronics', 49.99, 200, 2, FALSE);

INSERT INTO business_logic.orders (customer_id, required_date, order_status, total_amount, shipping_address, billing_address)
VALUES
  (1, CURRENT_DATE + INTERVAL '7 days', 'Processing', 485.96, '100 Main Street, New York, NY 10001', '100 Main Street, New York, NY 10001'),
  (2, CURRENT_DATE + INTERVAL '5 days', 'Pending', 89.99, '200 Oak Avenue, Los Angeles, CA 90001', '200 Oak Avenue, Los Angeles, CA 90001'),
  (3, CURRENT_DATE + INTERVAL '10 days', 'Shipped', 1049.95, '300 Pine Lane, Chicago, IL 60601', '300 Pine Lane, Chicago, IL 60601'),
  (4, CURRENT_DATE + INTERVAL '3 days', 'Delivered', 184.98, '400 Elm Street, Houston, TX 77001', '400 Elm Street, Houston, TX 77001'),
  (5, CURRENT_DATE + INTERVAL '8 days', 'Processing', 769.94, '500 Maple Drive, Phoenix, AZ 85001', '500 Maple Drive, Phoenix, AZ 85001');

INSERT INTO business_logic.order_details (order_id, product_id, quantity_ordered, unit_price, discount_percentage)
VALUES
  (1, 1, 3, 89.99, 5.00),
  (1, 3, 2, 34.99, 0.00),
  (2, 5, 1, 49.99, 0.00),
  (3, 2, 2, 349.99, 10.00),
  (3, 4, 1, 129.99, 0.00),
  (4, 1, 2, 89.99, 0.00),
  (4, 3, 1, 34.99, 5.00),
  (5, 5, 3, 49.99, 0.00),
  (5, 4, 2, 129.99, 0.00);

INSERT INTO data_warehouse.sales_summary (summary_date, customer_count, total_orders, total_revenue, average_order_value, fiscal_year, fiscal_quarter)
VALUES
  (CURRENT_DATE - INTERVAL '30 days', 125, 340, 95680.50, 281.41, 2024, 1),
  (CURRENT_DATE - INTERVAL '29 days', 128, 345, 97234.75, 281.84, 2024, 1),
  (CURRENT_DATE - INTERVAL '28 days', 130, 352, 99150.25, 281.54, 2024, 1);

INSERT INTO data_warehouse.customer_analytics (customer_id, total_purchases, total_spent, average_purchase_value, last_purchase_date, days_since_last_purchase, customer_lifetime_value, retention_status, segmentation_category)
VALUES
  (1, 12, 5874.50, 489.54, CURRENT_DATE - INTERVAL '5 days', 5, 5874.50, 'Active', 'High-Value'),
  (2, 8, 2145.80, 268.23, CURRENT_DATE - INTERVAL '15 days', 15, 2145.80, 'Active', 'Mid-Value'),
  (3, 25, 12450.00, 498.00, CURRENT_DATE - INTERVAL '2 days', 2, 12450.00, 'Active', 'Premium'),
  (4, 3, 495.60, 165.20, CURRENT_DATE - INTERVAL '45 days', 45, 495.60, 'At-Risk', 'Low-Value'),
  (5, 18, 8920.75, 495.60, CURRENT_DATE - INTERVAL '7 days', 7, 8920.75, 'Active', 'High-Value');

INSERT INTO business_logic.audit_log (table_name, operation_type, record_id, changed_columns, changed_by, session_id, source_application)
VALUES
  ('customers', 'INSERT', 1, 'first_name, last_name, email_address', 'app_admin', '550e8400-e29b-41d4-a716-446655440001'::uuid, 'data_migration_tool'),
  ('products', 'INSERT', 1, 'product_name, unit_price, quantity_in_stock', 'app_admin', '550e8400-e29b-41d4-a716-446655440002'::uuid, 'data_migration_tool'),
  ('orders', 'INSERT', 1, 'customer_id, order_status, total_amount', 'app_admin', '550e8400-e29b-41d4-a716-446655440003'::uuid, 'data_migration_tool');

ALTER TABLE business_logic.customers OWNER TO app_admin;
ALTER TABLE business_logic.products OWNER TO app_admin;
ALTER TABLE business_logic.orders OWNER TO app_admin;
ALTER TABLE business_logic.order_details OWNER TO app_admin;
ALTER TABLE business_logic.suppliers OWNER TO app_admin;
ALTER TABLE business_logic.audit_log OWNER TO app_admin;
ALTER TABLE data_warehouse.sales_summary OWNER TO app_admin;
ALTER TABLE data_warehouse.customer_analytics OWNER TO app_admin