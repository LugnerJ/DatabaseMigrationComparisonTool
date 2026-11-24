DROP VIEW IF EXISTS employee_project_summary;

DROP TABLE IF EXISTS order_items;

DROP TABLE IF EXISTS orders;

DROP TABLE IF EXISTS employee_projects;

DROP TABLE IF EXISTS products;

DROP TABLE IF EXISTS categories;

DROP TABLE IF EXISTS customers;

DROP TABLE IF EXISTS projects;

DROP TABLE IF EXISTS employees;

DROP TABLE IF EXISTS departments;

DROP TABLE IF EXISTS audit_log;

DROP ROLE IF EXISTS db_admin_role;

DROP ROLE IF EXISTS app_write_role;

DROP ROLE IF EXISTS app_read_role;

DROP ROLE IF EXISTS reporting_role;

CREATE ROLE db_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

CREATE ROLE app_write_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_read_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE reporting_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    budget_allocated NUMERIC(14,2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    annual_salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    manager_id BIGINT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id BIGINT REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    total_budget NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    project_id BIGINT NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    contact_email VARCHAR(255) UNIQUE,
    contact_phone VARCHAR(30),
    billing_address VARCHAR(255),
    billing_city VARCHAR(100),
    billing_country VARCHAR(100),
    credit_limit NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    parent_category_id BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    quantity_in_stock INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_country VARCHAR(100),
    total_amount NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_percentage NUMERIC(5,2) DEFAULT 0,
    line_total NUMERIC(14,2) DEFAULT 0
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO departments (department_name, department_code, location_city, location_country, budget_allocated)
VALUES
    ('Engineering', 'ENG', 'Berlin', 'Germany', 500000.00),
    ('Sales', 'SLS', 'Munich', 'Germany', 300000.00),
    ('Human Resources', 'HR', 'Hamburg', 'Germany', 150000.00),
    ('Finance', 'FIN', 'Frankfurt', 'Germany', 250000.00);

INSERT INTO categories (category_name, category_description)
VALUES
    ('Electronics', 'Electronic devices and accessories'),
    ('Furniture', 'Office and home furniture'),
    ('Software', 'Software licenses and subscriptions');

GRANT USAGE ON SCHEMA public TO app_write_role;

GRANT USAGE ON SCHEMA public TO app_read_role;

GRANT USAGE ON SCHEMA public TO reporting_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, customers, categories, products, orders, order_items TO app_write_role;

GRANT SELECT, INSERT ON audit_log TO app_write_role;

GRANT SELECT ON departments, employees, projects, employee_projects, customers, categories, products, orders, order_items TO app_read_role;

GRANT SELECT ON orders, order_items, customers, products TO reporting_role;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, customers, categories, products, orders, order_items, audit_log TO db_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO db_admin_role;

REVOKE INSERT, UPDATE, DELETE ON orders, order_items, customers, products FROM reporting_role;

CREATE VIEW employee_project_summary AS
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    p.project_name,
    ep.role_in_project,
    ep.allocation_percentage,
    ep.assigned_date
FROM employees e
JOIN departments d ON d.department_id = e.department_id
JOIN employee_projects ep ON ep.employee_id = e.employee_id
JOIN projects p ON p.project_id = ep.project_id;

GRANT SELECT ON employee_project_summary TO app_read_role;

GRANT SELECT ON employee_project_summary TO reporting_role;