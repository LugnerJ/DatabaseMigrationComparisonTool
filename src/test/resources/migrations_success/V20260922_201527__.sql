-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, application roles and configures permissions
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. CLEAN UP EXISTING OBJECTS (IDEMPOTENT RE-RUN SUPPORT)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

-- ---------------------------------------------------------------------
-- 2. CORE ORGANIZATIONAL TABLES
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    department_code     VARCHAR(20)  NOT NULL,
    is_active           BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

CREATE TABLE employees (
    employee_id         BIGSERIAL PRIMARY KEY,
    first_name          VARCHAR(80)  NOT NULL,
    last_name           VARCHAR(80)  NOT NULL,
    email_address        VARCHAR(180) NOT NULL,
    hire_date            DATE         NOT NULL DEFAULT CURRENT_DATE,
    salary_amount         NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        BIGINT,
    manager_id            BIGINT,
    is_active              BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employees_email UNIQUE (email_address)
);

CREATE TABLE projects (
    project_id           BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(160) NOT NULL,
    project_description    TEXT,
    start_date              DATE         NOT NULL DEFAULT CURRENT_DATE,
    end_date                 DATE,
    budget_amount              NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id              BIGINT,
    created_at                  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id     BIGSERIAL PRIMARY KEY,
    employee_id                BIGINT       NOT NULL,
    project_id                   BIGINT       NOT NULL,
    role_on_project                VARCHAR(100) NOT NULL DEFAULT 'contributor',
    allocated_hours                  NUMERIC(6,2) NOT NULL DEFAULT 0,
    assigned_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- 3. SALES / CATALOG TABLES
-- ---------------------------------------------------------------------
CREATE TABLE categories (
    category_id           BIGSERIAL PRIMARY KEY,
    category_name           VARCHAR(120) NOT NULL,
    parent_category_id       BIGINT,
    created_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id             BIGSERIAL PRIMARY KEY,
    product_name             VARCHAR(180) NOT NULL,
    product_sku                VARCHAR(64)  NOT NULL,
    unit_price                   NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity                 INTEGER      NOT NULL DEFAULT 0,
    category_id                     BIGINT,
    is_discontinued                   BOOLEAN      NOT NULL DEFAULT FALSE,
    created_at                         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_products_sku UNIQUE (product_sku)
);

CREATE TABLE orders (
    order_id                BIGSERIAL PRIMARY KEY,
    customer_full_name         VARCHAR(180) NOT NULL,
    customer_email_address        VARCHAR(180) NOT NULL,
    order_status                     VARCHAR(40)  NOT NULL DEFAULT 'PENDING',
    order_total_amount                  NUMERIC(14,2) NOT NULL DEFAULT 0,
    placed_by_employee_id                 BIGINT,
    created_at                              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id             BIGSERIAL PRIMARY KEY,
    order_id                    BIGINT       NOT NULL,
    product_id                    BIGINT       NOT NULL,
    quantity_ordered                 INTEGER      NOT NULL DEFAULT 1,
    unit_price_at_order                 NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total_amount                     NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at                              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 4. AUDIT / LOGGING TABLE
-- ---------------------------------------------------------------------
CREATE TABLE audit_log (
    audit_log_id             BIGSERIAL PRIMARY KEY,
    table_name_reference        VARCHAR(120) NOT NULL,
    record_reference_id            BIGINT,
    action_performed                  VARCHAR(40)  NOT NULL,
    performed_by_user                   VARCHAR(120),
    performed_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    additional_details                      TEXT
);

-- ---------------------------------------------------------------------
-- 5. FOREIGN KEY CONSTRAINTS (ADDED AFTER TABLE CREATION)
-- ---------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE CASCADE;

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE;

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (placed_by_employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

-- ---------------------------------------------------------------------
-- 6. HELPFUL INDEXES FOR COMMON LOOKUPS
-- ---------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_employee_id ON orders (placed_by_employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_reference ON audit_log (table_name_reference, record_reference_id);

-- ---------------------------------------------------------------------
-- 7. APPLICATION ROLES / USERS (IDEMPOTENT RE-CREATION)
-- ---------------------------------------------------------------------
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS hr_readonly_user;
DROP USER IF EXISTS sales_app_user;
DROP USER IF EXISTS sales_readonly_user;
DROP USER IF EXISTS audit_service_user;

CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER hr_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER sales_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER sales_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER audit_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

-- ---------------------------------------------------------------------
-- 8. ROLE-BASED GROUPING (IDEMPOTENT RE-CREATION)
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_department_role;
DROP ROLE IF EXISTS sales_department_role;
DROP ROLE IF EXISTS audit_department_role;

CREATE ROLE hr_department_role;
CREATE ROLE sales_department_role;
CREATE ROLE audit_department_role;

GRANT hr_department_role TO hr_admin_user;
GRANT hr_department_role TO hr_readonly_user;
GRANT sales_department_role TO sales_app_user;
GRANT sales_department_role TO sales_readonly_user;
GRANT audit_department_role TO audit_service_user;

-- ---------------------------------------------------------------------
-- 9. PERMISSION GRANTS FOR HR TABLES
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_user;

GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;

-- ---------------------------------------------------------------------
-- 10. PERMISSION GRANTS FOR SALES / CATALOG TABLES
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO sales_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO sales_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO sales_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO sales_app_user;

GRANT SELECT ON categories TO sales_readonly_user;
GRANT SELECT ON products TO sales_readonly_user;
GRANT SELECT ON orders TO sales_readonly_user;
GRANT SELECT ON order_items TO sales_readonly_user;

-- ---------------------------------------------------------------------
-- 11. PERMISSION GRANTS FOR AUDIT SERVICE
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT ON audit_log TO audit_service_user;
GRANT SELECT ON departments TO audit_service_user;
GRANT SELECT ON employees TO audit_service_user;
GRANT SELECT ON projects TO audit_service_user;
GRANT SELECT ON orders TO audit_service_user;
GRANT SELECT ON order_items TO audit_service_user;
GRANT SELECT ON products TO audit_service_user;

-- ---------------------------------------------------------------------
-- 12. REVOKE PUBLIC ACCESS TO ENFORCE LEAST PRIVILEGE
-- ---------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ---------------------------------------------------------------------
-- 13. USAGE GRANTS ON SEQUENCES FOR APPLICATION USERS
-- ---------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO audit_service_user;