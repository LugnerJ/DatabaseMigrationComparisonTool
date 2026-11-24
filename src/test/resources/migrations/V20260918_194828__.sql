DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS permission_roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  description TEXT,
  unit_price NUMERIC(10, 2) NOT NULL,
  category VARCHAR(100),
  supplier_name VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity_on_hand INTEGER DEFAULT 0,
  reorder_level INTEGER DEFAULT 10,
  warehouse_location VARCHAR(100),
  last_stock_check TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  delivery_date DATE,
  quantity INTEGER NOT NULL,
  total_amount NUMERIC(12, 2) NOT NULL,
  order_status VARCHAR(50) DEFAULT 'pending',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permission_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES permission_roles(role_id),
  table_name VARCHAR(100) NOT NULL,
  can_select BOOLEAN DEFAULT FALSE,
  can_insert BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  session_token VARCHAR(500) NOT NULL UNIQUE,
  login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  logout_timestamp TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  affected_record_id INTEGER,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO permission_roles (role_name, role_description) VALUES
  ('admin', 'Full access to all tables and operations'),
  ('editor', 'Can read, insert, update but not delete records'),
  ('viewer', 'Read-only access to all tables'),
  ('data_analyst', 'Limited read access to specific tables for analysis');

INSERT INTO user_permissions (role_id, table_name, can_select, can_insert, can_update, can_delete) VALUES
  (1, 'departments', TRUE, TRUE, TRUE, TRUE),
  (1, 'employees', TRUE, TRUE, TRUE, TRUE),
  (1, 'products', TRUE, TRUE, TRUE, TRUE),
  (1, 'inventory', TRUE, TRUE, TRUE, TRUE),
  (1, 'orders', TRUE, TRUE, TRUE, TRUE),
  (1, 'audit_logs', TRUE, FALSE, FALSE, FALSE),
  (2, 'departments', TRUE, TRUE, TRUE, FALSE),
  (2, 'employees', TRUE, TRUE, TRUE, FALSE),
  (2, 'products', TRUE, TRUE, TRUE, FALSE),
  (2, 'inventory', TRUE, TRUE, TRUE, FALSE),
  (2, 'orders', TRUE, TRUE, TRUE, FALSE),
  (3, 'departments', TRUE, FALSE, FALSE, FALSE),
  (3, 'employees', TRUE, FALSE, FALSE, FALSE),
  (3, 'products', TRUE, FALSE, FALSE, FALSE),
  (3, 'inventory', TRUE, FALSE, FALSE, FALSE),
  (3, 'orders', TRUE, FALSE, FALSE, FALSE),
  (4, 'departments', TRUE, FALSE, FALSE, FALSE),
  (4, 'orders', TRUE, FALSE, FALSE, FALSE);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, readonly_user;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permission_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_sessions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE products_product_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE inventory_inventory_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE orders_order_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permission_roles_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_sessions_session_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_user;
GRANT SELECT ON TABLE permission_roles TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE user_sessions TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE ON SEQUENCE inventory_inventory_id_seq TO app_user;
GRANT USAGE ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_sessions_session_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE products TO readonly_user;
GRANT SELECT ON TABLE inventory TO readonly_user;
GRANT SELECT ON TABLE orders TO readonly_user;
GRANT SELECT ON TABLE permission_roles TO readonly_user;
GRANT SELECT ON TABLE user_permissions TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_orders_product_id ON orders(product_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_user_sessions_employee_id ON user_sessions(employee_id);
CREATE INDEX idx_user_sessions_token ON user_sessions(session_token);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_table_name ON user_permissions(table_name);

INSERT INTO departments (department_name, description, budget) VALUES
  ('Sales', 'Sales and customer relationship management department', 500000.00),
  ('Engineering', 'Software and product engineering department', 750000.00),
  ('Operations', 'Operations and logistics department', 400000.00),
  ('Human Resources', 'Human resources and recruitment department', 300000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, is_active) VALUES
  ('John', 'Smith', 'john.smith@company.com', '555-0101', '2020-01-15', 65000.00, 1, TRUE),
  ('Mary', 'Johnson', 'mary.johnson@company.com', '555-0102', '2019-06-20', 72000.00, 2, TRUE),
  ('Robert', 'Williams', 'robert.williams@company.com', '555-0103', '2021-03-10', 58000.00, 3, TRUE),
  ('Patricia', 'Brown', 'patricia.brown@company.com', '555-0104', '2020-11-05', 61000.00, 4, TRUE);

INSERT INTO products (product_name, description, unit_price, category, supplier_name) VALUES
  ('Widget A', 'Premium quality widget for industrial use', 29.99, 'Widgets', 'Global Supplies Inc'),
  ('Widget B', 'Standard widget suitable for commercial applications', 19.99, 'Widgets', 'Global Supplies Inc'),
  ('Gadget X', 'Advanced gadget with multiple features', 149.99, 'Gadgets', 'Tech Solutions Ltd'),
  ('Gadget Y', 'Basic gadget for everyday use', 89.99, 'Gadgets', 'Tech Solutions Ltd');

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, warehouse_location) VALUES
  (1, 500, 50, 'Warehouse A - Shelf 1'),
  (2, 300, 75, 'Warehouse A - Shelf 2'),
  (3, 150, 25, 'Warehouse B - Shelf 5'),
  (4, 200, 40, 'Warehouse B - Shelf 6');

REVOKE ALL PRIVILEGES ON TABLE user_sessions FROM public;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM public;
REVOKE ALL PRIVILEGES ON TABLE user_permissions FROM public;
REVOKE ALL PRIVILEGES ON TABLE permission_roles FROM public;

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE inventory OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE permission_roles OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE user_sessions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;