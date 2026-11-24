-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, roles/users and manages permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING ROLES (IDEMPOTENT USER CREATION)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_analyst_user;

-- ------------------------------------------------------------
-- SECTION 2: CREATE ROLES / USERS WITH SECURE PASSWORD
-- ------------------------------------------------------------
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;

-- ------------------------------------------------------------
-- SECTION 4: CREATE CORE ORGANIZATIONAL TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(255),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id BIGINT REFERENCES departments (department_id),
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    department_id BIGINT REFERENCES departments (department_id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(8,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- SECTION 5: CREATE CATALOG & CUSTOMER TABLES
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(64) NOT NULL UNIQUE,
    category_id BIGINT REFERENCES categories (category_id),
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    shipped_date TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (order_id),
    product_id BIGINT NOT NULL REFERENCES products (product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 6: CREATE AUDIT LOG TABLE
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- SECTION 7: GRANT SCHEMA-LEVEL USAGE PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_user, app_readwrite_user, app_readonly_user, app_analyst_user;

-- ------------------------------------------------------------
-- SECTION 8: GRANT FULL PRIVILEGES TO ADMIN ROLE
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

-- ------------------------------------------------------------
-- SECTION 9: GRANT READ/WRITE PRIVILEGES TO READWRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, products, customers, orders, order_items TO app_readwrite_user;
GRANT SELECT, INSERT ON audit_log TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

-- ------------------------------------------------------------
-- SECTION 10: GRANT READ-ONLY PRIVILEGES TO READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON departments, employees, projects, employee_projects TO app_readonly_user;
GRANT SELECT ON categories, products, customers, orders, order_items TO app_readonly_user;
GRANT SELECT ON audit_log TO app_readonly_user;

-- ------------------------------------------------------------
-- SECTION 11: GRANT ANALYST ROLE SPECIFIC REPORTING ACCESS
-- ------------------------------------------------------------
GRANT SELECT ON orders, order_items, products, customers, categories TO app_analyst_user;
GRANT SELECT ON departments, employees, projects TO app_analyst_user;

-- ------------------------------------------------------------
-- SECTION 12: REVOKE DANGEROUS DEFAULT PUBLIC PRIVILEGES
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON departments, employees, projects, employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON categories, products, customers, orders, order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- SECTION 13: EXPLICITLY REVOKE WRITE ACCESS FROM ANALYST ROLE
-- ------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON orders, order_items, products, customers, categories FROM app_analyst_user;
REVOKE INSERT, UPDATE, DELETE ON departments, employees, projects FROM app_analyst_user;

-- ------------------------------------------------------------
-- SECTION 14: ADD FOREIGN KEY FOR SELF-REFERENCING MANAGER ID
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 15: ADD FOREIGN KEY FOR SELF-REFERENCING CATEGORY
-- ------------------------------------------------------------
ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

-- ------------------------------------------------------------
-- SECTION 16: CREATE PERFORMANCE INDEXES FOR COMMON QUERIES
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);