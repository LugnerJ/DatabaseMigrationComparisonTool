DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE migration_db TO migration_admin, migration_readonly, migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin, migration_readonly, migration_readwrite;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS suppliers;
CREATE TABLE IF NOT EXISTS departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(12, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS suppliers (
  supplier_id SERIAL PRIMARY KEY,
  supplier_name VARCHAR(255) NOT NULL UNIQUE,
  contact_person_name VARCHAR(150) NOT NULL,
  contact_email VARCHAR(255) UNIQUE NOT NULL,
  contact_phone VARCHAR(20) NOT NULL,
  country VARCHAR(100) NOT NULL,
  city VARCHAR(100) NOT NULL,
  postal_address TEXT NOT NULL,
  rating NUMERIC(3, 1) DEFAULT 5.0,
  is_verified BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS warehouse_locations (
  location_id SERIAL PRIMARY KEY,
  location_code VARCHAR(50) NOT NULL UNIQUE,
  location_name VARCHAR(255) NOT NULL,
  warehouse_name VARCHAR(255) NOT NULL,
  zone_identifier VARCHAR(50) NOT NULL,
  capacity_units INTEGER NOT NULL,
  available_units INTEGER NOT NULL,
  manager_name VARCHAR(150),
  temperature_controlled BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS product_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES product_categories(category_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_code VARCHAR(100) NOT NULL UNIQUE,
  product_name VARCHAR(255) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
  supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id),
  unit_price NUMERIC(10, 2) NOT NULL,
  quantity_on_hand INTEGER NOT NULL,
  minimum_stock_level INTEGER NOT NULL,
  location_id INTEGER NOT NULL REFERENCES warehouse_locations(location_id),
  reorder_quantity INTEGER NOT NULL,
  last_restock_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS customers (
  customer_id SERIAL PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  customer_email VARCHAR(255) UNIQUE NOT NULL,
  customer_phone VARCHAR(20) NOT NULL,
  billing_street_address VARCHAR(255) NOT NULL,
  billing_city VARCHAR(100) NOT NULL,
  billing_state_province VARCHAR(100) NOT NULL,
  billing_postal_code VARCHAR(20) NOT NULL,
  shipping_street_address VARCHAR(255),
  shipping_city VARCHAR(100),
  shipping_state_province VARCHAR(100),
  shipping_postal_code VARCHAR(20),
  customer_segment VARCHAR(50) DEFAULT 'STANDARD',
  total_purchase_amount NUMERIC(12, 2) DEFAULT 0.00,
  credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
  is_verified BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS orders (
  order_id SERIAL PRIMARY KEY,
  order_number VARCHAR(50) NOT NULL UNIQUE,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  order_date DATE NOT NULL,
  delivery_expected_date DATE NOT NULL,
  order_total_amount NUMERIC(12, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  tax_amount NUMERIC(10, 2) NOT NULL,
  final_order_amount NUMERIC(12, 2) NOT NULL,
  order_status VARCHAR(50) DEFAULT 'PENDING',
  payment_method VARCHAR(50),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  inventory_id INTEGER NOT NULL REFERENCES inventory(inventory_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_purchase NUMERIC(10, 2) NOT NULL,
  line_total_amount NUMERIC(12, 2) NOT NULL,
  item_discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by_user VARCHAR(255) NOT NULL,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE INDEX IF NOT EXISTS idx_employees_department ON employees(department_id);
CREATE INDEX IF NOT EXISTS idx_employees_email ON employees(email_address);
CREATE INDEX IF NOT EXISTS idx_employees_hire_date ON employees(hire_date);
CREATE INDEX IF NOT EXISTS idx_inventory_category ON inventory(category_id);
CREATE INDEX IF NOT EXISTS idx_inventory_supplier ON inventory(supplier_id);
CREATE INDEX IF NOT EXISTS idx_inventory_location ON inventory(location_id);
CREATE INDEX IF NOT EXISTS idx_inventory_product_code ON inventory(product_code);
CREATE INDEX IF NOT EXISTS idx_customers_email ON customers(customer_email);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_employee ON orders(employee_id);
CREATE INDEX IF NOT EXISTS idx_orders_order_date ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_orders_order_number ON orders(order_number);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_inventory ON order_items(inventory_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX IF NOT EXISTS idx_audit_logs_timestamp ON audit_logs(change_timestamp);
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;
INSERT INTO departments (department_name, department_code, budget_allocation) VALUES ('Operations', 'OPS', 500000.00), ('Sales', 'SALES', 750000.00), ('Warehouse Management', 'WH', 300000.00), ('Finance', 'FIN', 250000.00);
INSERT INTO product_categories (category_name, category_description, is_active) VALUES ('Electronics', 'Electronic devices and components', TRUE), ('Hardware', 'Physical hardware products', TRUE), ('Software', 'Software products and licenses', TRUE), ('Accessories', 'Various accessories', TRUE);
INSERT INTO suppliers (supplier_name, contact_person_name, contact_email, contact_phone, country, city, postal_address, rating, is_verified) VALUES ('Global Supplies Inc', 'John Mitchell', 'john.mitchell@globalsupplies.com', '+1-555-0101', 'United States', 'New York', '123 Supply Street, New York, NY 10001', 4.5, TRUE), ('European Distributors Ltd', 'Anna Schmidt', 'anna.schmidt@eudist.eu', '+49-30-123456', 'Germany', 'Berlin', '456 Distribution Ave, Berlin 10115', 4.8, TRUE), ('Asian Trading Partners', 'Wei Chen', 'wei.chen@astrade.cn', '+86-10-87654321', 'China', 'Beijing', '789 Trade Road, Beijing 100000', 4.2, TRUE);
INSERT INTO warehouse_locations (location_code, location_name, warehouse_name, zone_identifier, capacity_units, available_units, manager_name, temperature_controlled) VALUES ('WH1-A1', 'Zone A1', 'Main Warehouse', 'A', 10000, 7500, 'Robert Thompson', FALSE), ('WH1-B2', 'Zone B2', 'Main Warehouse', 'B', 8000, 6200, 'Patricia Johnson', TRUE), ('WH2-C1', 'Zone C1', 'Secondary Warehouse', 'C', 5000, 3800, 'Michael Davis', FALSE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, salary, department_id, is_active) VALUES ('James', 'Anderson', 'james.anderson@company.com', '+1-555-0001', '2020-01-15', 65000.00, 1, TRUE), ('Sarah', 'Wilson', 'sarah.wilson@company.com', '+1-555-0002', '2021-03-22', 72000.00, 2, TRUE), ('Christopher', 'Brown', 'christopher.brown@company.com', '+1-555-0003', '2019-06-10', 68000.00, 3, TRUE), ('Michelle', 'Martinez', 'michelle.martinez@company.com', '+1-555-0004', '2022-02-08', 55000.00, 4, TRUE);
INSERT INTO customers (customer_name, customer_email, customer_phone, billing_street_address, billing_city, billing_state_province, billing_postal_code, shipping_street_address, shipping_city, shipping_state_province, shipping_postal_code, customer_segment, total_purchase_amount, credit_limit, is_verified) VALUES ('Acme Corporation', 'orders@acmecorp.com', '+1-555-1001', '100 Business Park', 'Chicago', 'Illinois', '60601', '100 Business Park', 'Chicago', 'Illinois', '60601', 'PREMIUM', 150000.00, 500000.00, TRUE), ('Tech Solutions Ltd', 'procurement@techsolutions.com', '+1-555-1002', '200 Innovation Drive', 'San Francisco', 'California', '94105', '205 Tech Street', 'Palo Alto', 'California', '94301', 'STANDARD', 85000.00, 200000.00, TRUE), ('Global Retail Inc', 'buyers@globalretail.com', '+1-555-1003', '300 Shopping Center', 'Miami', 'Florida', '33101', '305 Distribution Way', 'Miami', 'Florida', '33102', 'STANDARD', 45000.00, 100000.00, TRUE);
INSERT INTO inventory (product_code, product_name, category_id, supplier_id, unit_price, quantity_on_hand, minimum_stock_level, location_id, reorder_quantity, last_restock_date) VALUES ('PROD-001', 'Industrial Control Unit', 1, 1, 250.00, 500, 100, 1, 200, '2024-01-10'), ('PROD-002', 'Network Router Pro', 1, 2, 450.00, 300, 50, 2, 150, '2024-01-05'), ('PROD-003', 'Steel Fasteners Kit', 2, 1, 35.50, 2000, 500, 1, 1000, '2024-01-08'), ('PROD-004', 'Software License Bundle', 3, 3, 999.99, 75, 10, 3, 50, '2024-01-12');
INSERT INTO orders (order_number, customer_id, employee_id, order_date, delivery_expected_date, order_total_amount, discount_percentage, tax_amount, final_order_amount, order_status, payment_method) VALUES ('ORD-2024-001', 1, 1, '2024-01-15', '2024-01-22', 10000.00, 5.00, 1500.00, 10950.00, 'CONFIRMED', 'Bank Transfer'), ('ORD-2024-002', 2, 2, '2024-01-16', '2024-01-25', 5500.00, 0.00, 825.00, 6325.00, 'PROCESSING', 'Credit Card'), ('ORD-2024-003', 3, 1, '2024-01-17', '2024-01-28', 8750.00, 10.00, 1181.25, 8756.25, 'PENDING', 'Purchase Order');
INSERT INTO order_items (order_id, inventory_id, quantity_ordered, unit_price_at_purchase, line_total_amount, item_discount_percentage) VALUES (1, 1, 10, 250.00, 2500.00, 5.00), (1, 3, 100, 35.50, 3550.00, 0.00), (2, 2, 5, 450.00, 2250.00, 0.00), (3, 4, 2, 999.99, 1999.98, 10.00);
INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values, changed_by_user, ip_address, session_id) VALUES ('employees', 'INSERT', 1, NULL, 'first_name:James,last_name:Anderson,salary:65000', 'migration_admin', '192.168.1.100', 'sess_001'), ('inventory', 'UPDATE', 1, 'quantity_on_hand:450', 'quantity_on_hand:500', 'migration_admin', '192.168.1.100', 'sess_001'), ('orders', 'INSERT', 1, NULL, 'order_number:ORD-2024-001,customer_id:1', 'migration_admin', '192.168.1.101', 'sess_002');