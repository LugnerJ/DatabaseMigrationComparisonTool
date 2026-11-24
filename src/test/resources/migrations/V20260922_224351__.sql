-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, indexes and permission grants
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ---------------------------------------------------------------------

DROP USER IF EXISTS app_admin_user;
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB LOGIN;

DROP USER IF EXISTS app_readonly_user;
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_readwrite_user;
CREATE USER app_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

DROP USER IF EXISTS app_reporting_user;
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

-- ---------------------------------------------------------------------
-- SECTION 2: SCHEMA CLEAN-UP (DROP EXISTING TABLES IF PRESENT)
-- ---------------------------------------------------------------------

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

-- ---------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ---------------------------------------------------------------------

CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_location  VARCHAR(200),
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         BIGINT REFERENCES departments(department_id),
    manager_id            BIGINT,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id            BIGSERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description    TEXT,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    department_id          BIGINT REFERENCES departments(department_id),
    project_status         VARCHAR(50) NOT NULL DEFAULT 'PLANNED'
);

CREATE TABLE employee_projects (
    employee_id            BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id             BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_role           VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE categories (
    category_id            BIGSERIAL PRIMARY KEY,
    category_name           VARCHAR(150) NOT NULL UNIQUE,
    category_description    TEXT
);

CREATE TABLE products (
    product_id             BIGSERIAL PRIMARY KEY,
    product_name            VARCHAR(200) NOT NULL,
    category_id             BIGINT REFERENCES categories(category_id),
    unit_price               NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity            INTEGER NOT NULL DEFAULT 0,
    is_discontinued           BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

CREATE TABLE customers (
    customer_id             BIGSERIAL PRIMARY KEY,
    company_name              VARCHAR(255) NOT NULL,
    contact_name               VARCHAR(150),
    contact_email              VARCHAR(255) NOT NULL UNIQUE,
    phone_number                VARCHAR(50),
    registration_date            DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id                 BIGSERIAL PRIMARY KEY,
    customer_id                BIGINT NOT NULL REFERENCES customers(customer_id),
    employee_id                 BIGINT REFERENCES employees(employee_id),
    order_date                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    shipped_date                  DATE,
    order_status                   VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id              BIGSERIAL PRIMARY KEY,
    order_id                      BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id                     BIGINT NOT NULL REFERENCES products(product_id),
    quantity                         INTEGER NOT NULL DEFAULT 1,
    unit_price                        NUMERIC(10,2) NOT NULL DEFAULT 0,
    discount_percentage                 NUMERIC(5,2) NOT NULL DEFAULT 0
);

CREATE TABLE audit_log (
    audit_id                    BIGSERIAL PRIMARY KEY,
    table_name                     VARCHAR(100) NOT NULL,
    operation_type                   VARCHAR(20) NOT NULL,
    changed_by                         VARCHAR(150) NOT NULL DEFAULT current_user,
    changed_at                           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    old_data                             TEXT,
    new_data                             TEXT
);

-- ---------------------------------------------------------------------
-- SECTION 4: FOREIGN KEY FOR SELF-REFERENCING MANAGER COLUMN
-- ---------------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

-- ---------------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE
-- ---------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

-- ---------------------------------------------------------------------
-- SECTION 6: PERMISSION MANAGEMENT
-- ---------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_reporting_user;

GRANT USAGE ON SCHEMA public TO app_admin_user, app_readonly_user, app_readwrite_user, app_reporting_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT ON departments, employees, projects, employee_projects,
    categories, products, customers, orders, order_items, audit_log
    TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects,
    employee_projects, categories, products, customers, orders, order_items
    TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

GRANT SELECT ON orders, order_items, customers, products, categories
    TO app_reporting_user;

GRANT INSERT ON audit_log TO app_readwrite_user, app_reporting_user;

REVOKE DELETE ON audit_log FROM app_readwrite_user;

-- ---------------------------------------------------------------------
-- SECTION 7: OWNERSHIP ASSIGNMENT
-- ---------------------------------------------------------------------

ALTER TABLE departments OWNER TO app_admin_user;
ALTER TABLE employees OWNER TO app_admin_user;
ALTER TABLE projects OWNER TO app_admin_user;
ALTER TABLE employee_projects OWNER TO app_admin_user;
ALTER TABLE categories OWNER TO app_admin_user;
ALTER TABLE products OWNER TO app_admin_user;
ALTER TABLE customers OWNER TO app_admin_user;
ALTER TABLE orders OWNER TO app_admin_user;
ALTER TABLE order_items OWNER TO app_admin_user;
ALTER TABLE audit_log OWNER TO app_admin_user;