-- ============================================================
-- MIGRATION: Enterprise Resource Management Schema
-- Creates roles/users, tables, relationships, and permissions
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS sales_readonly_user;
CREATE ROLE sales_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS inventory_manager_user;
CREATE ROLE inventory_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_viewer_user;
CREATE ROLE audit_viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_role;
CREATE ROLE app_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: CORE ORGANIZATIONAL TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    department_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_notes     TEXT
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    department_id        INTEGER REFERENCES departments(department_id),
    manager_id           INTEGER REFERENCES employees(employee_id),
    salary               NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    employment_type      VARCHAR(30) NOT NULL DEFAULT 'FULL_TIME'
                          CHECK (employment_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACT', 'INTERN'))
);

-- ------------------------------------------------------------
-- SECTION 4: CUSTOMER / SALES DOMAIN TABLES
-- ------------------------------------------------------------

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    customer_name        VARCHAR(150) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    phone                VARCHAR(30),
    address_line1        VARCHAR(200),
    address_line2        VARCHAR(200),
    city                 VARCHAR(100),
    postal_code          VARCHAR(20),
    country              VARCHAR(100) NOT NULL DEFAULT 'UNKNOWN',
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points        INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name         VARCHAR(120) NOT NULL UNIQUE,
    category_description  TEXT,
    parent_category_id    INTEGER REFERENCES categories(category_id)
);

CREATE TABLE suppliers (
    supplier_id          SERIAL PRIMARY KEY,
    supplier_name         VARCHAR(150) NOT NULL,
    contact_email         VARCHAR(150),
    contact_phone         VARCHAR(30),
    address               VARCHAR(250),
    reliability_score     NUMERIC(3,2) NOT NULL DEFAULT 5.00
                          CHECK (reliability_score BETWEEN 0.00 AND 10.00)
);

CREATE TABLE products (
    product_id           SERIAL PRIMARY KEY,
    product_name          VARCHAR(200) NOT NULL,
    category_id           INTEGER REFERENCES categories(category_id),
    supplier_id           INTEGER REFERENCES suppliers(supplier_id),
    unit_price            NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity         INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_threshold      INTEGER NOT NULL DEFAULT 10 CHECK (reorder_threshold >= 0),
    product_description    TEXT,
    discontinued           BOOLEAN NOT NULL DEFAULT FALSE
);

-- ------------------------------------------------------------
-- SECTION 5: ORDER PROCESSING TABLES
-- ------------------------------------------------------------

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id           INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id           INTEGER REFERENCES employees(employee_id),
    order_date             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status           VARCHAR(30) NOT NULL DEFAULT 'PENDING'
                          CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    total_amount           NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    shipping_address        VARCHAR(250),
    payment_method          VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD'
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id               INTEGER NOT NULL REFERENCES orders(order_id),
    product_id             INTEGER NOT NULL REFERENCES products(product_id),
    quantity                INTEGER NOT NULL CHECK (quantity > 0),
    unit_price               NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    line_total                NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (line_total >= 0)
);

-- ------------------------------------------------------------
-- SECTION 6: INVENTORY & AUDIT TABLES
-- ------------------------------------------------------------

CREATE TABLE inventory_logs (
    inventory_log_id     SERIAL PRIMARY KEY,
    product_id             INTEGER NOT NULL REFERENCES products(product_id),
    change_quantity          INTEGER NOT NULL,
    reason                    VARCHAR(200) NOT NULL DEFAULT 'ADJUSTMENT',
    logged_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    logged_by                VARCHAR(100) NOT NULL DEFAULT CURRENT_USER
);

CREATE TABLE audit_log (
    audit_id              SERIAL PRIMARY KEY,
    table_name              VARCHAR(100) NOT NULL,
    operation_type            VARCHAR(20) NOT NULL
                          CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by                VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                    TEXT,
    new_data                    TEXT
);

-- ------------------------------------------------------------
-- SECTION 7: PERMISSIONS AND GRANTS
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_admin_user, sales_readonly_user, inventory_manager_user, audit_viewer_user, app_service_role;

GRANT ALL PRIVILEGES ON departments, employees TO hr_admin_user;
GRANT SELECT ON customers, orders, order_items, products, categories TO sales_readonly_user;
GRANT SELECT, INSERT, UPDATE ON products, suppliers, inventory_logs, order_items TO inventory_manager_user;
GRANT SELECT ON audit_log TO audit_viewer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    departments, employees, customers, categories, suppliers,
    products, orders, order_items, inventory_logs
    TO app_service_role;

GRANT SELECT, INSERT ON audit_log TO app_service_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user, inventory_manager_user, app_service_role;

REVOKE ALL PRIVILEGES ON audit_log FROM sales_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON products, categories, suppliers FROM sales_readonly_user;