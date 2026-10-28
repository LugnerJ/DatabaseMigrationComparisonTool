DROP DATABASE IF EXISTS analytics_reporting_db;
CREATE DATABASE analytics_reporting_db;

DROP ROLE IF EXISTS admin_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS readonly_user;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readwrite_user;
CREATE ROLE readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS corporate_hr CASCADE;
CREATE SCHEMA corporate_hr;

DROP SCHEMA IF EXISTS sales_management CASCADE;
CREATE SCHEMA sales_management;

COMMIT;

DROP TABLE IF EXISTS corporate_hr.departments CASCADE;
CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL UNIQUE,
    department_code CHAR(6) NOT NULL,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS corporate_hr.employees CASCADE;
CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER,
    manager_id INTEGER,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS corporate_hr.projects CASCADE;
CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    department_id INTEGER,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) CHECK (budget >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED'))
);

DROP TABLE IF EXISTS corporate_hr.employee_projects CASCADE;
CREATE TABLE corporate_hr.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    allocated_hours NUMERIC(6,2) DEFAULT 0,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    PRIMARY KEY (employee_id, project_id)
);

DROP TABLE IF EXISTS corporate_hr.salaries CASCADE;
CREATE TABLE corporate_hr.salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    effective_date DATE NOT NULL,
    base_salary NUMERIC(12,2) NOT NULL,
    bonus NUMERIC(10,2) DEFAULT 0,
    currency VARCHAR(3) NOT NULL DEFAULT 'USD'
);

DROP TABLE IF EXISTS corporate_hr.audit_log CASCADE;
CREATE TABLE corporate_hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

ALTER TABLE corporate_hr.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES corporate_hr.departments(department_id) ON DELETE CASCADE;
ALTER TABLE corporate_hr.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corporate_hr.employees(employee_id);
ALTER TABLE corporate_hr.projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES corporate_hr.departments(department_id);
ALTER TABLE corporate_hr.employee_projects ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees(employee_id) ON DELETE CASCADE;
ALTER TABLE corporate_hr.employee_projects ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES corporate_hr.projects(project_id) ON DELETE CASCADE;
ALTER TABLE corporate_hr.salaries ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees(employee_id) ON DELETE CASCADE;

COMMIT;

DROP TABLE IF EXISTS sales_management.customers CASCADE;
CREATE TABLE sales_management.customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address TEXT,
    registered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

DROP TABLE IF EXISTS sales_management.categories CASCADE;
CREATE TABLE sales_management.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

DROP TABLE IF EXISTS sales_management.products CASCADE;
CREATE TABLE sales_management.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

DROP TABLE IF EXISTS sales_management.orders CASCADE;
CREATE TABLE sales_management.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    order_status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS sales_management.order_items CASCADE;
CREATE TABLE sales_management.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL
);

COMMIT;

ALTER TABLE sales_management.products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES sales_management.categories(category_id);
ALTER TABLE sales_management.orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES sales_management.customers(customer_id) ON DELETE CASCADE;
ALTER TABLE sales_management.order_items ADD CONSTRAINT fk_oi_order FOREIGN KEY (order_id) REFERENCES sales_management.orders(order_id) ON DELETE CASCADE;
ALTER TABLE sales_management.order_items ADD CONSTRAINT fk_oi_product FOREIGN KEY (product_id) REFERENCES sales_management.products(product_id);

COMMIT;

DROP INDEX IF EXISTS corporate_hr.idx_employees_department;
CREATE INDEX idx_employees_department ON corporate_hr.employees(department_id);

DROP INDEX IF EXISTS corporate_hr.idx_employees_manager;
CREATE INDEX idx_employees_manager ON corporate_hr.employees(manager_id);

DROP INDEX IF EXISTS sales_management.idx_orders_customer;
CREATE INDEX idx_orders_customer ON sales_management.orders(customer_id);

DROP INDEX IF EXISTS sales_management.idx_order_items_order;
CREATE INDEX idx_order_items_order ON sales_management.order_items(order_id);

DROP INDEX IF EXISTS sales_management.idx_products_category;
CREATE INDEX idx_products_category ON sales_management.products(category_id);

COMMIT;

GRANT USAGE ON SCHEMA corporate_hr TO readonly_user, readwrite_user, admin_user;
GRANT USAGE ON SCHEMA sales_management TO readonly_user, readwrite_user, admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA sales_management TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_hr TO readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales_management TO readwrite_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales_management TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO readwrite_user, admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales_management TO readwrite_user, admin_user;

COMMIT;