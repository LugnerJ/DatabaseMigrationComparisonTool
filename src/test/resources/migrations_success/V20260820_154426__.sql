DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_details;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_divisions;

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  established_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  annual_budget NUMERIC(15, 2),
  employee_count INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  manager_name VARCHAR(255),
  budget_allocation NUMERIC(15, 2),
  headcount_target INTEGER,
  operational_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(division_id, department_code)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'active',
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(255) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES categories(category_id),
  display_order INTEGER,
  is_visible BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES categories(category_id),
  product_name VARCHAR(255) NOT NULL,
  product_code VARCHAR(100) NOT NULL UNIQUE,
  product_description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL,
  cost_price NUMERIC(10, 2),
  stock_quantity INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  supplier_name VARCHAR(255),
  is_discontinued BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  order_date DATE NOT NULL,
  required_delivery_date DATE,
  actual_delivery_date DATE,
  total_amount NUMERIC(15, 2),
  order_status VARCHAR(50) DEFAULT 'pending',
  payment_status VARCHAR(50) DEFAULT 'unpaid',
  shipping_address TEXT,
  billing_address TEXT,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_ordered INTEGER NOT NULL,
  unit_price_at_order NUMERIC(10, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0,
  line_total NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100),
  action_type VARCHAR(100),
  permission_level VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaction_details (
  transaction_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  transaction_type VARCHAR(50) NOT NULL,
  transaction_amount NUMERIC(15, 2) NOT NULL,
  transaction_date TIMESTAMP NOT NULL,
  payment_method VARCHAR(100),
  reference_number VARCHAR(255) UNIQUE,
  transaction_status VARCHAR(50) DEFAULT 'completed',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  affected_record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  session_id VARCHAR(255)
);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON company_divisions, departments, employees, categories, products, orders, order_items, user_permissions TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON company_divisions, departments, employees, categories, products, orders, order_items, user_permissions, transaction_details, audit_logs TO app_readonly;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_transaction_details_order_id ON transaction_details(order_id);
CREATE INDEX idx_transaction_details_employee_id ON transaction_details(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_departments_division_id ON departments(division_id);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);

INSERT INTO company_divisions (division_name, division_code, established_date, headquarters_location, annual_budget, employee_count) VALUES
  ('North American Operations', 'NAO', '2015-01-15', 'New York, USA', 50000000.00, 450),
  ('European Division', 'EUDIV', '2016-06-20', 'London, UK', 45000000.00, 380),
  ('Asia Pacific Region', 'APAC', '2017-03-10', 'Singapore', 55000000.00, 520);

INSERT INTO departments (division_id, department_name, department_code, manager_name, budget_allocation, headcount_target, operational_status) VALUES
  (1, 'Sales and Marketing', 'SAM', 'John Thompson', 8500000.00, 85, 'active'),
  (1, 'Operations and Logistics', 'OL', 'Maria Rodriguez', 12000000.00, 120, 'active'),
  (2, 'Research and Development', 'RND', 'Dr. James Wilson', 15000000.00, 150, 'active'),
  (2, 'Customer Support Services', 'CSS', 'Sarah Johnson', 5000000.00, 60, 'active'),
  (3, 'Financial Services', 'FS', 'David Chen', 6000000.00, 55, 'active');

INSERT INTO categories (category_name, category_description, parent_category_id, display_order, is_visible) VALUES
  ('Electronics', 'Electronic devices and components', NULL, 1, TRUE),
  ('Software Solutions', 'Software products and licenses', NULL, 2, TRUE),
  ('Consulting Services', 'Professional consulting and advisory', NULL, 3, TRUE),
  ('Mobile Devices', 'Smartphones and tablets', 1, 10, TRUE),
  ('Computing Equipment', 'Computers and peripherals', 1, 11, TRUE);

INSERT INTO products (category_id, product_name, product_code, product_description, unit_price, cost_price, stock_quantity, reorder_level, supplier_name, is_discontinued) VALUES
  (1, 'Enterprise Server X5000', 'ESVR5K', 'High-performance enterprise server with redundancy', 15000.00, 9000.00, 25, 5, 'TechSupply Corp', FALSE),
  (2, 'Enterprise Database License', 'EDBL2024', 'Database management system with support', 5000.00, 1000.00, 100, 10, 'SoftCorp Industries', FALSE),
  (4, 'Professional Mobile Device Pro', 'PMD-PRO', 'Flagship mobile device for professionals', 1200.00, 600.00, 150, 20, 'DeviceManufacturers Inc', FALSE),
  (5, 'Workstation Computer Elite', 'WSCE2024', 'High-end workstation for design and engineering', 4500.00, 2500.00, 40, 10, 'ComputerSystems Ltd', FALSE),
  (3, 'Strategic Business Consulting', 'SBC-STRAT', 'Full-year strategic consulting engagement', 50000.00, 15000.00, 8, 2, 'Elite Consultants', FALSE);

INSERT INTO employees (department_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, employment_status, manager_id) VALUES
  (1, 'Alexander', 'Bennett', 'alexander.bennett@company.com', '+1-212-555-0101', '2018-05-15', 95000.00, 'Senior Sales Director', 'active', NULL),
  (1, 'Emily', 'Patterson', 'emily.patterson@company.com', '+1-212-555-0102', '2019-07-22', 75000.00, 'Sales Manager', 'active', 1),
  (2, 'Marcus', 'Sterling', 'marcus.sterling@company.com', '+1-212-555-0103', '2017-03-10', 88000.00, 'Operations Director', 'active', NULL),
  (3, 'Dr. Priya', 'Kapoor', 'priya.kapoor@company.com', '+44-20-555-0104', '2016-09-01', 125000.00, 'Lead Research Scientist', 'active', NULL),
  (4, 'Robert', 'Harrison', 'robert.harrison@company.com', '+44-20-555-0105', '2020-01-15', 68000.00, 'Customer Support Manager', 'active', NULL),
  (5, 'Victoria', 'Lawrence', 'victoria.lawrence@company.com', '+65-6555-0106', '2018-11-20', 110000.00, 'Finance Manager', 'active', NULL);

INSERT INTO orders (employee_id, order_date, required_delivery_date, total_amount, order_status, payment_status, shipping_address, billing_address, notes) VALUES
  (1, '2024-01-15', '2024-01-30', 45000.00, 'completed', 'paid', '123 Enterprise Way, New York, NY 10001', '123 Enterprise Way, New York, NY 10001', 'Large enterprise order'),
  (2, '2024-02-20', '2024-03-10', 18500.00, 'processing', 'paid', '456 Corporate Drive, Boston, MA 02108', '456 Corporate Drive, Boston, MA 02108', 'Standard office supplies'),
  (5, '2024-03-01', '2024-03-15', 125000.00, 'pending', 'unpaid', '789 Financial Plaza, Singapore 048624', '789 Financial Plaza, Singapore 048624', 'Enterprise consulting engagement');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_order, discount_percentage, line_total) VALUES
  (1, 1, 3, 15000.00, 5.00, 42750.00),
  (1, 2, 5, 5000.00, 10.00, 22500.00),
  (2, 4, 4, 4500.00, 0.00, 18000.00),
  (3, 3, 100, 1200.00, 15.00, 102000.00);

INSERT INTO user_permissions (permission_name, permission_description, resource_type, action_type, permission_level) VALUES
  ('create_order', 'Permission to create new orders', 'orders', 'create', 'user'),
  ('view_order', 'Permission to view existing orders', 'orders', 'read', 'user'),
  ('update_order', 'Permission to update order information', 'orders', 'update', 'manager'),
  ('delete_order', 'Permission to delete orders', 'orders', 'delete', 'admin'),
  ('manage_products', 'Permission to manage product catalog', 'products', 'all', 'admin'),
  ('view_products', 'Permission to view product information', 'products', 'read', 'user'),
  ('manage_employees', 'Permission to manage employee records', 'employees', 'all', 'admin'),
  ('view_employees', 'Permission to view employee directory', 'employees', 'read', 'user'),
  ('manage_permissions', 'Permission to manage user permissions', 'permissions', 'all', 'admin'),
  ('view_analytics', 'Permission to view business analytics', 'analytics', 'read', 'manager');

INSERT INTO transaction_details (order_id, employee_id, transaction_type, transaction_amount, transaction_date, payment_method, reference_number, transaction_status, notes) VALUES
  (1, 1, 'payment', 45000.00, '2024-01-16 10:30:00', 'bank_transfer', 'TXN-2024-001001', 'completed', 'Payment received for enterprise order'),
  (2, 2, 'payment', 18500.00, '2024-02-21 14:15:00', 'credit_card', 'TXN-2024-001002', 'completed', 'Payment processed successfully'),
  (3, 5, 'deposit', 62500.00, '2024-03-02 09:00:00', 'bank_transfer', 'TXN-2024-001003', 'pending', 'Initial deposit for consulting engagement');

INSERT INTO audit_logs (table_name, operation_type, affected_record_id, old_values, new_values, changed_by, ip_address, session_id) VALUES
  ('orders', 'INSERT', 1, NULL, '{"order_id": 1, "employee_id": 1, "total_amount": 45000.00}', 'app_admin', '192.168.1.100', 'SESSION-001'),
  ('order_items', 'INSERT', 1, NULL, '{"order_item_id": 1, "order_id": 1, "product_id": 1}', 'app_admin', '192.168.1.100', 'SESSION-001'),
  ('employees', 'UPDATE', 1, '{"salary": 90000.00}', '{"salary": 95000.00}', 'app_admin', '192.168.1.101', 'SESSION-002'),
  ('products', 'UPDATE', 1, '{"stock_quantity": 20}', '{"stock_quantity": 25}', 'app_user', '192.168.1.102', 'SESSION-003');