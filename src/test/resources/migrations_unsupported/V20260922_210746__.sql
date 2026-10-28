-- ============================================================
-- MIGRATION: Corporate HR & Sales Management System
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- SECTION 3: CREATE PARENT TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id        SERIAL PRIMARY KEY,
    department_name       VARCHAR(120) NOT NULL,
    department_code       VARCHAR(20) NOT NULL UNIQUE,
    department_budget      NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_is_active   BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    employee_first_name    VARCHAR(80) NOT NULL,
    employee_last_name     VARCHAR(80) NOT NULL,
    employee_email         VARCHAR(160) NOT NULL UNIQUE,
    employee_hire_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary        NUMERIC(12,2) NOT NULL DEFAULT 0,
    employee_department_id INTEGER,
    employee_manager_id    INTEGER,
    employee_is_active     BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_employee_department FOREIGN KEY (employee_department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employee_manager FOREIGN KEY (employee_manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(150) NOT NULL,
    project_description    TEXT,
    project_start_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date       DATE,
    project_budget         NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_department_id  INTEGER,
    CONSTRAINT fk_project_department FOREIGN KEY (project_department_id) REFERENCES departments (department_id)
);

CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    customer_full_name     VARCHAR(160) NOT NULL,
    customer_email         VARCHAR(160) NOT NULL UNIQUE,
    customer_phone         VARCHAR(30),
    customer_address       VARCHAR(255),
    customer_created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    customer_is_vip        BOOLEAN NOT NULL DEFAULT FALSE
);

-- ------------------------------------------------------------
-- SECTION 4: CREATE JUNCTION / DEPENDENT TABLES
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id   SERIAL PRIMARY KEY,
    employee_project_employee_id INTEGER NOT NULL,
    employee_project_project_id  INTEGER NOT NULL,
    employee_project_role         VARCHAR(60) NOT NULL DEFAULT 'contributor',
    employee_project_assigned_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_project_employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (employee_project_project_id) REFERENCES projects (project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_project_employee_id, employee_project_project_id)
);

CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name           VARCHAR(120) NOT NULL UNIQUE,
    category_description    TEXT,
    category_parent_id      INTEGER,
    CONSTRAINT fk_category_parent FOREIGN KEY (category_parent_id) REFERENCES categories (category_id)
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name            VARCHAR(160) NOT NULL,
    product_sku             VARCHAR(60) NOT NULL UNIQUE,
    product_price           NUMERIC(12,2) NOT NULL DEFAULT 0,
    product_stock_quantity  INTEGER NOT NULL DEFAULT 0,
    product_category_id     INTEGER,
    product_created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (product_category_id) REFERENCES categories (category_id)
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    order_customer_id       INTEGER NOT NULL,
    order_status             VARCHAR(30) NOT NULL DEFAULT 'pending',
    order_total_amount        NUMERIC(14,2) NOT NULL DEFAULT 0,
    order_created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_shipped_at          TIMESTAMP,
    CONSTRAINT fk_order_customer FOREIGN KEY (order_customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id          SERIAL PRIMARY KEY,
    order_item_order_id      INTEGER NOT NULL,
    order_item_product_id    INTEGER NOT NULL,
    order_item_quantity       INTEGER NOT NULL DEFAULT 1,
    order_item_unit_price     NUMERIC(12,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_order_item_order FOREIGN KEY (order_item_order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_item_product FOREIGN KEY (order_item_product_id) REFERENCES products (product_id)
);

CREATE TABLE audit_log (
    audit_log_id           SERIAL PRIMARY KEY,
    audit_log_table_name      VARCHAR(80) NOT NULL,
    audit_log_action           VARCHAR(20) NOT NULL,
    audit_log_performed_by     INTEGER,
    audit_log_performed_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    audit_log_details          TEXT,
    CONSTRAINT fk_audit_log_employee FOREIGN KEY (audit_log_performed_by) REFERENCES employees (employee_id)
);

-- ------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department ON employees (employee_department_id);
CREATE INDEX idx_employees_manager ON employees (employee_manager_id);
CREATE INDEX idx_projects_department ON projects (project_department_id);
CREATE INDEX idx_products_category ON products (product_category_id);
CREATE INDEX idx_orders_customer ON orders (order_customer_id);
CREATE INDEX idx_order_items_order ON order_items (order_item_order_id);
CREATE INDEX idx_order_items_product ON order_items (order_item_product_id);
CREATE INDEX idx_audit_log_table ON audit_log (audit_log_table_name);

-- ------------------------------------------------------------
-- SECTION 6: TABLE COMMENTS
-- ------------------------------------------------------------
COMMENT ON TABLE departments IS 'Stores all corporate departments and their budgets';
COMMENT ON TABLE employees IS 'Stores employee master data including hierarchical manager relation';
COMMENT ON TABLE projects IS 'Stores active and historical projects per department';
COMMENT ON TABLE employee_projects IS 'Mapping table between employees and projects they participate in';
COMMENT ON TABLE customers IS 'Stores customer master data for sales operations';
COMMENT ON TABLE categories IS 'Hierarchical product categories';
COMMENT ON TABLE products IS 'Product catalog with pricing and stock information';
COMMENT ON TABLE orders IS 'Customer orders header information';
COMMENT ON TABLE order_items IS 'Line items belonging to a customer order';
COMMENT ON TABLE audit_log IS 'Generic audit trail for tracked table modifications';

-- ------------------------------------------------------------
-- SECTION 7: PERMISSIONS MANAGEMENT
-- ------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readwrite;

GRANT CONNECT ON DATABASE postgres TO app_admin, app_readwrite, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;