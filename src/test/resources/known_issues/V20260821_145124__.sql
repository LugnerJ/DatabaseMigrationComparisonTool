DROP DATABASE IF EXISTS corporate_analytics_db;

CREATE DATABASE corporate_analytics_db;

DROP SCHEMA IF EXISTS human_resources;

CREATE SCHEMA human_resources;

DROP SCHEMA IF EXISTS sales_operations;

CREATE SCHEMA sales_operations;

DROP TABLE IF EXISTS human_resources.employee_projects;

DROP TABLE IF EXISTS human_resources.projects;

DROP TABLE IF EXISTS human_resources.employees;

DROP TABLE IF EXISTS human_resources.departments;

DROP TABLE IF EXISTS sales_operations.order_items;

DROP TABLE IF EXISTS sales_operations.orders;

DROP TABLE IF EXISTS sales_operations.products;

DROP TABLE IF EXISTS sales_operations.customers;

CREATE TABLE human_resources.departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_department_name UNIQUE (department_name),
    CONSTRAINT chk_department_budget_positive CHECK (department_budget >= 0.00)
);

CREATE TABLE human_resources.employees (
    employee_id BIGINT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id BIGINT,
    manager_id BIGINT,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES human_resources.departments (department_id) ON DELETE CASCADE,
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES human_resources.employees (employee_id),
    CONSTRAINT chk_salary_non_negative CHECK (salary >= 0.00),
    CONSTRAINT chk_employment_status_valid CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'TERMINATED', 'ON_LEAVE'))
);

CREATE TABLE human_resources.projects (
    project_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    lead_employee_id BIGINT,
    CONSTRAINT pk_projects PRIMARY KEY (project_id),
    CONSTRAINT fk_project_lead FOREIGN KEY (lead_employee_id) REFERENCES human_resources.employees (employee_id),
    CONSTRAINT chk_project_dates_valid CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE human_resources.employee_projects (
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    assigned_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES human_resources.employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES human_resources.projects (project_id) ON DELETE CASCADE,
    CONSTRAINT chk_hours_allocated_positive CHECK (hours_allocated >= 0.00)
);

CREATE TABLE sales_operations.customers (
    customer_id BIGINT NOT NULL,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    contact_email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    credit_limit NUMERIC(12,2) NOT NULL DEFAULT 1000.00,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customer_email UNIQUE (contact_email),
    CONSTRAINT chk_credit_limit_positive CHECK (credit_limit >= 0.00)
);

CREATE TABLE sales_operations.products (
    product_id BIGINT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_category VARCHAR(100) NOT NULL DEFAULT 'GENERAL',
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT chk_unit_price_positive CHECK (unit_price >= 0.00),
    CONSTRAINT chk_stock_quantity_non_negative CHECK (stock_quantity >= 0)
);

CREATE TABLE sales_operations.orders (
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    shipping_address VARCHAR(300),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES sales_operations.customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_status_valid CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    CONSTRAINT chk_total_amount_non_negative CHECK (total_amount >= 0.00)
);

CREATE TABLE sales_operations.order_items (
    order_item_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES sales_operations.orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES sales_operations.products (product_id),
    CONSTRAINT chk_quantity_positive CHECK (quantity > 0),
    CONSTRAINT chk_line_total_non_negative CHECK (line_total >= 0.00)
);

DROP ROLE IF EXISTS hr_admin_role;

CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS sales_readonly_role;

CREATE ROLE sales_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS sales_readwrite_role;

CREATE ROLE sales_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS reporting_analyst_role;

CREATE ROLE reporting_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

GRANT USAGE ON SCHEMA human_resources TO hr_admin_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA human_resources TO hr_admin_role;

GRANT USAGE ON SCHEMA sales_operations TO sales_readwrite_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales_operations TO sales_readwrite_role;

GRANT USAGE ON SCHEMA sales_operations TO sales_readonly_role;

GRANT SELECT ON ALL TABLES IN SCHEMA sales_operations TO sales_readonly_role;

GRANT USAGE ON SCHEMA human_resources TO reporting_analyst_role;

GRANT USAGE ON SCHEMA sales_operations TO reporting_analyst_role;

GRANT SELECT ON human_resources.departments TO reporting_analyst_role;

GRANT SELECT ON human_resources.employees TO reporting_analyst_role;

GRANT SELECT ON sales_operations.orders TO reporting_analyst_role;

GRANT SELECT ON sales_operations.order_items TO reporting_analyst_role;

REVOKE INSERT, UPDATE, DELETE ON sales_operations.customers FROM sales_readonly_role;

REVOKE ALL PRIVILEGES ON human_resources.employee_projects FROM reporting_analyst_role;

ALTER TABLE human_resources.employees ADD COLUMN work_email VARCHAR(255);

ALTER TABLE sales_operations.orders ADD COLUMN internal_notes TEXT;

ALTER TABLE human_resources.departments ADD COLUMN cost_center_code VARCHAR(50);

INSERT INTO human_resources.departments (department_id, department_name, department_budget, department_location)
VALUES
    (1, 'Engineering', 500000.00, 'Building A, Floor 3'),
    (2, 'Human Resources', 150000.00, 'Building B, Floor 1'),
    (3, 'Sales', 300000.00, 'Building C, Floor 2');

INSERT INTO sales_operations.products (product_id, product_name, product_category, unit_price, stock_quantity)
VALUES
    (1, 'Enterprise Software License', 'SOFTWARE', 4999.99, 50),
    (2, 'Cloud Storage Subscription', 'SERVICES', 299.50, 1000),
    (3, 'Data Analytics Suite', 'SOFTWARE', 8999.00, 25);