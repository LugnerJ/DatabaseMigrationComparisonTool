-- =====================================================================
-- MIGRATION: Complex schema creation with roles, tables, and privileges
-- Target: PostgreSQL 16
-- =====================================================================

-- =====================================================================
-- SECTION 1: ROLE / USER MANAGEMENT
-- =====================================================================

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_analyst;
CREATE ROLE app_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- =====================================================================
-- SECTION 2: DROP EXISTING TABLES (dependency-safe order, no CASCADE)
-- =====================================================================

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;

-- =====================================================================
-- SECTION 3: TABLE CREATION
-- =====================================================================

CREATE TABLE departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL UNIQUE,
    department_code         VARCHAR(20) NOT NULL UNIQUE,
    department_description  TEXT,
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id             BIGSERIAL PRIMARY KEY,
    department_id           BIGINT NOT NULL REFERENCES departments (department_id),
    first_name               VARCHAR(100) NOT NULL,
    last_name                VARCHAR(100) NOT NULL,
    email_address            VARCHAR(255) NOT NULL UNIQUE,
    phone_number             VARCHAR(30),
    hire_date                DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                VARCHAR(150),
    annual_salary            NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    is_manager               BOOLEAN NOT NULL DEFAULT FALSE,
    manager_employee_id      BIGINT,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id               BIGSERIAL PRIMARY KEY,
    project_name              VARCHAR(200) NOT NULL,
    project_code               VARCHAR(30) NOT NULL UNIQUE,
    project_status              VARCHAR(30) NOT NULL DEFAULT 'PLANNING',
    project_start_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date            DATE,
    estimated_budget             NUMERIC(16, 2) DEFAULT 0.00,
    created_at                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id          BIGSERIAL PRIMARY KEY,
    employee_id                  BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id                   BIGINT NOT NULL REFERENCES projects (project_id),
    role_on_project               VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage          NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at                   TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE categories (
    category_id                    BIGSERIAL PRIMARY KEY,
    category_name                   VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id              BIGINT,
    created_at                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE customers (
    customer_id                     BIGSERIAL PRIMARY KEY,
    full_name                        VARCHAR(200) NOT NULL,
    email_address                    VARCHAR(255) NOT NULL UNIQUE,
    shipping_address                  TEXT,
    billing_address                   TEXT,
    customer_since                     DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points                     INTEGER NOT NULL DEFAULT 0,
    is_vip                              BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id                          BIGSERIAL PRIMARY KEY,
    category_id                          BIGINT NOT NULL REFERENCES categories (category_id),
    product_name                          VARCHAR(250) NOT NULL,
    product_sku                            VARCHAR(60) NOT NULL UNIQUE,
    product_description                     TEXT,
    unit_price                               NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    stock_quantity                            INTEGER NOT NULL DEFAULT 0,
    is_discontinued                            BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                                     BIGSERIAL PRIMARY KEY,
    customer_id                                   BIGINT NOT NULL REFERENCES customers (customer_id),
    order_status                                   VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date                                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date                                     TIMESTAMP WITHOUT TIME ZONE,
    total_amount                                      NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    payment_method                                     VARCHAR(50),
    created_at                                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id                                        BIGSERIAL PRIMARY KEY,
    order_id                                              BIGINT NOT NULL REFERENCES orders (order_id),
    product_id                                             BIGINT NOT NULL REFERENCES products (product_id),
    quantity_ordered                                        INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase                                   NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    line_total                                                NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    created_at                                                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id                                                BIGSERIAL PRIMARY KEY,
    table_name_affected                                          VARCHAR(150) NOT NULL,
    operation_type                                                VARCHAR(20) NOT NULL,
    changed_by_user                                                VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description                                              TEXT,
    changed_at                                                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================================
-- SECTION 4: INDEXES FOR PERFORMANCE
-- =====================================================================

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_employee_id ON employees (manager_employee_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_name_affected ON audit_log (table_name_affected);

-- =====================================================================
-- SECTION 5: SCHEMA-LEVEL AND TABLE-LEVEL PRIVILEGES
-- =====================================================================

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly, app_analyst, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;

GRANT SELECT ON customers TO app_analyst;
GRANT SELECT ON orders TO app_analyst;
GRANT SELECT ON order_items TO app_analyst;
GRANT SELECT ON products TO app_analyst;
GRANT SELECT ON categories TO app_analyst;

GRANT SELECT ON audit_log TO app_auditor;
GRANT INSERT ON audit_log TO app_readwrite;
GRANT INSERT ON audit_log TO app_admin;

REVOKE ALL PRIVILEGES ON employees FROM app_analyst;
REVOKE ALL PRIVILEGES ON departments FROM app_analyst;
REVOKE ALL PRIVILEGES ON employee_projects FROM app_analyst;

-- =====================================================================
-- SECTION 6: ADDITIONAL FOREIGN-KEY-RELATED ALTER TABLE STATEMENTS
-- =====================================================================

ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order_id_extra FOREIGN KEY (order_id) REFERENCES orders (order_id) MATCH SIMPLE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product_id_extra FOREIGN KEY (product_id) REFERENCES products (product_id) MATCH SIMPLE;