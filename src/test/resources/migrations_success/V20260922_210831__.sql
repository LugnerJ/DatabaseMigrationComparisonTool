DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code),
    CONSTRAINT chk_departments_budget CHECK (department_budget >= 0)
);

CREATE TABLE categories (
    category_id BIGINT NOT NULL,
    category_name VARCHAR(120) NOT NULL,
    parent_category_id BIGINT,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_categories_name UNIQUE (category_name),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE employees (
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(200) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id),
    CONSTRAINT chk_employees_salary CHECK (salary >= 0)
);

CREATE TABLE customers (
    customer_id BIGINT NOT NULL,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(80) NOT NULL,
    contact_last_name VARCHAR(80) NOT NULL,
    contact_email VARCHAR(200) NOT NULL,
    contact_phone VARCHAR(30),
    billing_address VARCHAR(300),
    shipping_address VARCHAR(300),
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (contact_email),
    CONSTRAINT chk_customers_credit_limit CHECK (credit_limit >= 0)
);

CREATE TABLE products (
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_sku VARCHAR(60) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (product_sku),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT chk_products_price CHECK (unit_price >= 0),
    CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0)
);

CREATE TABLE projects (
    project_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    lead_employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_projects PRIMARY KEY (project_id),
    CONSTRAINT fk_projects_lead_employee FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT chk_projects_budget CHECK (project_budget >= 0),
    CONSTRAINT chk_projects_status CHECK (project_status IN ('PLANNED', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE project_assignments (
    assignment_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_project_assignments PRIMARY KEY (assignment_id),
    CONSTRAINT uq_project_assignments_unique UNIQUE (project_id, employee_id),
    CONSTRAINT fk_project_assignments_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT fk_project_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT chk_project_assignments_allocation CHECK (allocation_percentage > 0 AND allocation_percentage <= 100)
);

CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    handled_by_employee_id BIGINT,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_cost NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    delivered_date TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (handled_by_employee_id) REFERENCES employees (employee_id),
    CONSTRAINT chk_orders_total CHECK (total_amount >= 0),
    CONSTRAINT chk_orders_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'RETURNED'))
);

CREATE TABLE order_items (
    order_item_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12,2) NOT NULL,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT chk_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_items_discount CHECK (discount_percentage >= 0 AND discount_percentage <= 100)
);

CREATE TABLE audit_log (
    audit_id BIGINT NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by_employee_id BIGINT,
    old_data TEXT,
    new_data TEXT,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id),
    CONSTRAINT fk_audit_log_employee FOREIGN KEY (performed_by_employee_id) REFERENCES employees (employee_id),
    CONSTRAINT chk_audit_log_action CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

GRANT ALL PRIVILEGES ON departments, categories, employees, customers, products, projects, project_assignments, orders, order_items, audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, categories, employees, customers, products, projects, project_assignments, orders, order_items TO app_readwrite;

GRANT SELECT ON departments, categories, employees, customers, products, projects, project_assignments, orders, order_items, audit_log TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON orders TO app_auditor;

REVOKE ALL PRIVILEGES ON audit_log FROM app_readwrite;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readonly;