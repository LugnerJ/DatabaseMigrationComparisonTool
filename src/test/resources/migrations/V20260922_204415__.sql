-- ============================================================
-- COMPLEX MIGRATION: SCHEMA CREATION, USER MANAGEMENT & GRANTS
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (IN REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: DROP EXISTING ROLES / USERS IF THEY ALREADY EXIST
-- ------------------------------------------------------------
DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_writer_user;
DROP USER IF EXISTS app_readonly_user;
DROP USER IF EXISTS app_auditor_user;

-- ------------------------------------------------------------
-- STEP 3: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    location            VARCHAR(200),
    budget_allocated    NUMERIC(14,2) DEFAULT 0,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email                VARCHAR(150) UNIQUE NOT NULL,
    hire_date            DATE NOT NULL,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id            INTEGER,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name        VARCHAR(100) NOT NULL UNIQUE,
    description           TEXT,
    created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id           SERIAL PRIMARY KEY,
    supplier_name         VARCHAR(150) NOT NULL,
    contact_email          VARCHAR(150),
    phone_number             VARCHAR(30),
    address                    TEXT,
    created_at                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id             SERIAL PRIMARY KEY,
    product_name           VARCHAR(150) NOT NULL,
    category_id              INTEGER,
    supplier_id               INTEGER,
    unit_price                  NUMERIC(12,2) NOT NULL DEFAULT 0,
    units_in_stock             INTEGER DEFAULT 0,
    discontinued                BOOLEAN DEFAULT FALSE,
    created_at                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id              SERIAL PRIMARY KEY,
    customer_name            VARCHAR(150) NOT NULL,
    email                       VARCHAR(150) UNIQUE NOT NULL,
    phone_number                  VARCHAR(30),
    address                        TEXT,
    loyalty_points                  INTEGER DEFAULT 0,
    created_at                       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                   SERIAL PRIMARY KEY,
    customer_id                    INTEGER,
    employee_id                       INTEGER,
    order_date                          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date                          TIMESTAMP,
    status                                   VARCHAR(30) DEFAULT 'pending',
    total_amount                              NUMERIC(14,2) DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id                 SERIAL PRIMARY KEY,
    order_id                          INTEGER,
    product_id                           INTEGER,
    quantity                                INTEGER NOT NULL DEFAULT 1,
    unit_price                                 NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_percentage                           NUMERIC(5,2) DEFAULT 0
);

CREATE TABLE inventory_log (
    log_id                          SERIAL PRIMARY KEY,
    product_id                         INTEGER,
    change_quantity                       INTEGER NOT NULL,
    change_reason                            VARCHAR(200),
    changed_at                                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id                          SERIAL PRIMARY KEY,
    table_name                            VARCHAR(100) NOT NULL,
    operation_type                           VARCHAR(20) NOT NULL,
    changed_by                                  VARCHAR(100),
    change_details                                 TEXT,
    changed_at                                        TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory_log
    ADD CONSTRAINT fk_inventory_log_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ------------------------------------------------------------
-- STEP 5: ADD EXTRA COLUMNS FOR TRACKING (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE departments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE customers ADD COLUMN preferred_contact_method VARCHAR(30) DEFAULT 'email';
ALTER TABLE orders ADD COLUMN cancellation_reason VARCHAR(200);
ALTER TABLE products ADD COLUMN last_restock_date TIMESTAMP;

-- ------------------------------------------------------------
-- STEP 6: CREATE ROLES / USERS
-- ------------------------------------------------------------

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 7: GRANT / REVOKE PERMISSIONS
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON employees FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON categories FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON suppliers FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON products FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON customers FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON orders FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON order_items FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON inventory_log FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly_user;

GRANT SELECT ON departments TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON categories TO app_readonly_user;
GRANT SELECT ON suppliers TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;
GRANT SELECT ON inventory_log TO app_readonly_user;
GRANT SELECT ON audit_log TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON categories TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON suppliers TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer_user;
GRANT SELECT, INSERT, UPDATE ON inventory_log TO app_writer_user;

GRANT ALL PRIVILEGES ON departments TO app_admin_user;
GRANT ALL PRIVILEGES ON employees TO app_admin_user;
GRANT ALL PRIVILEGES ON categories TO app_admin_user;
GRANT ALL PRIVILEGES ON suppliers TO app_admin_user;
GRANT ALL PRIVILEGES ON products TO app_admin_user;
GRANT ALL PRIVILEGES ON customers TO app_admin_user;
GRANT ALL PRIVILEGES ON orders TO app_admin_user;
GRANT ALL PRIVILEGES ON order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON inventory_log TO app_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_user;

GRANT SELECT ON audit_log TO app_auditor_user;
GRANT INSERT ON audit_log TO app_auditor_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_user;

-- ------------------------------------------------------------
-- STEP 8: FINAL SANITY UPDATES (SAMPLE SEED DATA)
-- ------------------------------------------------------------

INSERT INTO departments (department_name, location, budget_allocated, department_code)
VALUES
    ('Human Resources', 'Building A - Floor 1', 150000.00, 'HR001'),
    ('Engineering', 'Building B - Floor 3', 950000.00, 'ENG002'),
    ('Sales', 'Building C - Floor 2', 500000.00, 'SAL003');

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Devices and gadgets including computers and phones'),
    ('Furniture', 'Office and home furniture items'),
    ('Stationery', 'Office supplies and stationery items');

INSERT INTO suppliers (supplier_name, contact_email, phone_number, address)
VALUES
    ('Global Tech Supplies', 'contact@globaltech.example', '+1-555-0100', '123 Tech Park Avenue'),
    ('Office Comfort Inc', 'sales@officecomfort.example', '+1-555-0200', '456 Comfort Lane');