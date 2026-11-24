DROP DATABASE IF EXISTS migration_complex_db;
CREATE DATABASE migration_complex_db;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS salary_reviews;
DROP TABLE IF EXISTS training_enrollments;
DROP TABLE IF EXISTS performance_metrics;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  billing_address TEXT NOT NULL,
  shipping_address TEXT NOT NULL,
  country VARCHAR(50),
  state_province VARCHAR(50),
  postal_code VARCHAR(20),
  customer_type VARCHAR(20) CHECK (customer_type IN ('individual', 'corporate', 'government')),
  credit_limit NUMERIC(12, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  last_purchase_date TIMESTAMP
);

CREATE TABLE product_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id INTEGER REFERENCES product_categories(category_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  product_code VARCHAR(50) NOT NULL UNIQUE,
  category_id INTEGER NOT NULL REFERENCES product_categories(category_id),
  unit_price NUMERIC(10, 2) NOT NULL,
  cost_price NUMERIC(10, 2) NOT NULL,
  description TEXT,
  supplier_name VARCHAR(100),
  minimum_stock_level INTEGER DEFAULT 10,
  reorder_quantity INTEGER DEFAULT 50,
  is_discontinued BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory (
  inventory_id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL UNIQUE REFERENCES products(product_id),
  quantity_on_hand INTEGER NOT NULL DEFAULT 0,
  quantity_reserved INTEGER NOT NULL DEFAULT 0,
  warehouse_location VARCHAR(100),
  last_stock_check TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  order_number VARCHAR(50) NOT NULL UNIQUE,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  employee_id INTEGER REFERENCES employees(employee_id),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  required_date DATE,
  shipped_date TIMESTAMP,
  order_status VARCHAR(20) CHECK (order_status IN ('pending', 'confirmed', 'shipped', 'delivered', 'cancelled')) DEFAULT 'pending',
  order_total NUMERIC(12, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  tax_amount NUMERIC(12, 2) DEFAULT 0.00,
  freight_cost NUMERIC(10, 2) DEFAULT 0.00,
  payment_method VARCHAR(30) CHECK (payment_method IN ('credit_card', 'debit_card', 'bank_transfer', 'check', 'cash')),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  product_id INTEGER NOT NULL REFERENCES products(product_id),
  quantity INTEGER NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL,
  discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
  line_total NUMERIC(12, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(150) NOT NULL,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  lead_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(20) CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')) DEFAULT 'planning',
  budget NUMERIC(12, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE performance_metrics (
  metric_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  productivity_score NUMERIC(5, 2),
  quality_score NUMERIC(5, 2),
  collaboration_score NUMERIC(5, 2),
  communication_score NUMERIC(5, 2),
  overall_score NUMERIC(5, 2),
  reviewed_by_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_comments TEXT,
  review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE training_enrollments (
  enrollment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  training_name VARCHAR(150) NOT NULL,
  training_provider VARCHAR(100),
  enrollment_date DATE NOT NULL,
  completion_date DATE,
  hours_completed NUMERIC(8, 2),
  certification_earned BOOLEAN DEFAULT FALSE,
  certification_number VARCHAR(100),
  training_cost NUMERIC(10, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE salary_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL,
  previous_salary NUMERIC(10, 2) NOT NULL,
  new_salary NUMERIC(10, 2) NOT NULL,
  salary_increase_percentage NUMERIC(5, 2),
  effective_date DATE NOT NULL,
  review_reason VARCHAR(200),
  approved_by_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  logout_time TIMESTAMP,
  session_duration INTERVAL,
  ip_address VARCHAR(45),
  user_agent TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(10) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')) NOT NULL,
  record_id INTEGER,
  user_name VARCHAR(100),
  old_values TEXT,
  new_values TEXT,
  change_reason VARCHAR(255),
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  affected_columns VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE migration_complex_db TO app_admin, app_user, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, customers, product_categories, products, inventory, orders, order_items, projects, project_assignments, performance_metrics, training_enrollments, salary_reviews, user_sessions, audit_logs TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments, employees, customers, product_categories, products, inventory, orders, order_items, projects, project_assignments, performance_metrics, training_enrollments, salary_reviews, user_sessions, audit_logs TO app_readonly;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CREATE ON SCHEMA public TO app_admin;

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_country ON customers(country);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_code ON products(product_code);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_projects_lead ON projects(lead_employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_performance_metrics_employee ON performance_metrics(employee_id);
CREATE INDEX idx_performance_metrics_reviewer ON performance_metrics(reviewed_by_employee_id);
CREATE INDEX idx_training_enrollments_employee ON training_enrollments(employee_id);
CREATE INDEX idx_salary_reviews_employee ON salary_reviews(employee_id);
CREATE INDEX idx_salary_reviews_approver ON salary_reviews(approved_by_employee_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_user_sessions_active ON user_sessions(is_active);

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE customers OWNER TO app_admin;
ALTER TABLE product_categories OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE inventory OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE order_items OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE performance_metrics OWNER TO app_admin;
ALTER TABLE training_enrollments OWNER TO app_admin;
ALTER TABLE salary_reviews OWNER TO app_admin;
ALTER TABLE user_sessions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO departments (department_name, department_code, description) VALUES
('Sales', 'SAL', 'Sales and customer management department with focus on revenue generation and customer relationship management'),
('Human Resources', 'HR', 'Human resources and recruitment department managing employee relations and organizational development'),
('Operations', 'OPS', 'Operational management and logistics coordinating supply chain and warehouse activities'),
('Finance', 'FIN', 'Financial planning and analysis managing budgets and financial reporting'),
('Information Technology', 'IT', 'Technology and systems management maintaining infrastructure and software solutions');

INSERT INTO product_categories (category_name, category_description) VALUES
('Electronics', 'Electronic devices and accessories including computers smartphones and peripherals'),
('Clothing', 'Apparel and fashion items for men women and children'),
('Books', 'Books and educational materials for professional and personal development'),
('Home & Garden', 'Home improvement and garden supplies for residential applications'),
('Sports', 'Sports equipment and accessories for various athletic activities and recreational purposes');