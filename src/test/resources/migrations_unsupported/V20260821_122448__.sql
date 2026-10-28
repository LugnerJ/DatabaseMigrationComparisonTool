DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS sales_manager;
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS payroll_auditor;
CREATE ROLE payroll_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS human_resources CASCADE;
CREATE SCHEMA human_resources;

DROP SCHEMA IF EXISTS sales_department CASCADE;
CREATE SCHEMA sales_department;

DROP SCHEMA IF EXISTS payroll_department CASCADE;
CREATE SCHEMA payroll_department;

DROP TABLE IF EXISTS human_resources.departments;
CREATE TABLE human_resources.departments (
    department_id BIGINT NOT NULL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS human_resources.employees;
CREATE TABLE human_resources.employees (
    employee_id BIGINT NOT NULL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(120) NOT NULL,
    department_id BIGINT,
    manager_id BIGINT,
    base_salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    termination_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS payroll_department.salary_history;
CREATE TABLE payroll_department.salary_history (
    salary_history_id BIGINT NOT NULL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    previous_salary NUMERIC(12,2) NOT NULL,
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    approved_by BIGINT,
    effective_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS payroll_department.payroll_runs;
CREATE TABLE payroll_department.payroll_runs (
    payroll_run_id BIGINT NOT NULL PRIMARY KEY,
    run_period_start DATE NOT NULL,
    run_period_end DATE NOT NULL,
    total_gross_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    total_tax_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    total_net_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    processed_by BIGINT,
    processed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    run_status VARCHAR(30) NOT NULL DEFAULT 'DRAFT'
);

DROP TABLE IF EXISTS sales_department.customers;
CREATE TABLE sales_department.customers (
    customer_id BIGINT NOT NULL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    contact_phone VARCHAR(30),
    billing_address VARCHAR(255),
    shipping_address VARCHAR(255),
    customer_since DATE NOT NULL DEFAULT CURRENT_DATE,
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 1000.00,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS sales_department.orders;
CREATE TABLE sales_department.orders (
    order_id BIGINT NOT NULL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    required_date DATE,
    shipped_date DATE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    notes VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS sales_department.order_items;
CREATE TABLE sales_department.order_items (
    order_item_id BIGINT NOT NULL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS sales_department.sales_territories;
CREATE TABLE sales_department.sales_territories (
    territory_id BIGINT NOT NULL PRIMARY KEY,
    territory_name VARCHAR(150) NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    assigned_manager_id BIGINT,
    annual_sales_target NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE human_resources.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES human_resources.departments (department_id) ON DELETE CASCADE;

ALTER TABLE human_resources.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES human_resources.employees (employee_id);

ALTER TABLE payroll_department.salary_history ADD CONSTRAINT fk_salary_history_employee FOREIGN KEY (employee_id) REFERENCES human_resources.employees (employee_id) ON DELETE CASCADE;

ALTER TABLE payroll_department.salary_history ADD CONSTRAINT fk_salary_history_approver FOREIGN KEY (approved_by) REFERENCES human_resources.employees (employee_id);

ALTER TABLE payroll_department.payroll_runs ADD CONSTRAINT fk_payroll_runs_processor FOREIGN KEY (processed_by) REFERENCES human_resources.employees (employee_id);

ALTER TABLE sales_department.orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES sales_department.customers (customer_id) ON DELETE CASCADE;

ALTER TABLE sales_department.orders ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES human_resources.employees (employee_id);

ALTER TABLE sales_department.order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES sales_department.orders (order_id) ON DELETE CASCADE;

ALTER TABLE sales_department.sales_territories ADD CONSTRAINT fk_territories_manager FOREIGN KEY (assigned_manager_id) REFERENCES human_resources.employees (employee_id);

GRANT USAGE ON SCHEMA human_resources TO hr_admin, app_readonly, payroll_auditor;

GRANT USAGE ON SCHEMA sales_department TO sales_manager, app_readonly;

GRANT USAGE ON SCHEMA payroll_department TO payroll_auditor, hr_admin;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA human_resources TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA human_resources TO app_readonly;

GRANT SELECT ON ALL TABLES IN SCHEMA human_resources TO payroll_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales_department TO sales_manager;

GRANT SELECT ON ALL TABLES IN SCHEMA sales_department TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA payroll_department TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA payroll_department TO payroll_auditor;

REVOKE ALL PRIVILEGES ON sales_department.customers FROM app_readonly;

GRANT SELECT (customer_id, company_name, contact_email, customer_since) ON sales_department.customers TO app_readonly;

REVOKE ALL PRIVILEGES ON payroll_department.salary_history FROM app_readonly;

REVOKE INSERT, UPDATE, DELETE ON payroll_department.salary_history FROM payroll_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA human_resources TO hr_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales_department TO sales_manager;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA payroll_department TO hr_admin;