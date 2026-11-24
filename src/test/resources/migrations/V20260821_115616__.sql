DROP DATABASE IF EXISTS company_analytics;
CREATE DATABASE company_analytics;

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_reader;
CREATE ROLE hr_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS job_titles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(14,2) DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE job_titles (
    job_title_id SERIAL PRIMARY KEY,
    title_name VARCHAR(100) NOT NULL UNIQUE,
    min_salary NUMERIC(12,2) NOT NULL CHECK (min_salary >= 0),
    max_salary NUMERIC(12,2) NOT NULL CHECK (max_salary >= min_salary),
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    job_title_id INTEGER REFERENCES job_titles(job_title_id) ON DELETE CASCADE,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_terminated BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0 NOT NULL,
    lead_employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    status VARCHAR(30) DEFAULT 'planning' NOT NULL
);

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00 CHECK (allocation_percentage BETWEEN 0 AND 100),
    UNIQUE (employee_id, project_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    is_vip BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    parent_category_id INTEGER REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER DEFAULT 0 NOT NULL CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    order_status VARCHAR(30) DEFAULT 'pending' NOT NULL,
    total_amount NUMERIC(14,2) DEFAULT 0 NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(14,2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    amount_paid NUMERIC(14,2) NOT NULL CHECK (amount_paid >= 0)
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE employees OWNER TO hr_admin;
ALTER TABLE departments OWNER TO hr_admin;
ALTER TABLE job_titles OWNER TO hr_admin;
ALTER TABLE projects OWNER TO hr_admin;
ALTER TABLE employee_projects OWNER TO hr_admin;
ALTER TABLE customers OWNER TO hr_admin;
ALTER TABLE categories OWNER TO hr_admin;
ALTER TABLE products OWNER TO hr_admin;
ALTER TABLE orders OWNER TO hr_admin;
ALTER TABLE order_items OWNER TO hr_admin;
ALTER TABLE payments OWNER TO hr_admin;
ALTER TABLE audit_log OWNER TO audit_service;

GRANT USAGE ON SCHEMA public TO hr_admin, hr_writer, hr_reader, audit_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, job_titles, employees, projects, employee_projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, categories, products, orders, order_items, payments TO hr_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer;

GRANT SELECT ON departments, job_titles, projects, employee_projects TO hr_reader;
GRANT SELECT ON customers, categories, products, orders, order_items, payments TO hr_reader;
GRANT SELECT (employee_id, first_name, last_name, department_id, job_title_id) ON employees TO hr_reader;

GRANT SELECT, INSERT ON audit_log TO audit_service;
GRANT SELECT ON audit_log TO hr_admin;

REVOKE ALL ON audit_log FROM hr_writer;
REVOKE ALL ON audit_log FROM hr_reader;
REVOKE DELETE ON employees FROM hr_writer;
REVOKE DELETE ON payments FROM hr_writer;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS last_promotion_date DATE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS newsletter_subscribed BOOLEAN DEFAULT FALSE NOT NULL;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipping_address VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_reference VARCHAR(100);