-- ============================================================
-- COMPLEX MIGRATION: Multi-Table Schema with Users & Permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (child -> parent) if they exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles/users if they exist
-- ------------------------------------------------------------
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS sales_app_user;
DROP USER IF EXISTS readonly_analyst_user;
DROP USER IF EXISTS inventory_manager_user;

-- ------------------------------------------------------------
-- STEP 3: Create fresh users with required password
-- ------------------------------------------------------------
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id         SERIAL PRIMARY KEY,
    department_name        VARCHAR(150) NOT NULL,
    location                VARCHAR(200),
    established_date       DATE DEFAULT CURRENT_DATE,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id             SERIAL PRIMARY KEY,
    department_id           INTEGER REFERENCES departments(department_id),
    full_name                VARCHAR(200) NOT NULL,
    email                     VARCHAR(255) UNIQUE NOT NULL,
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                     NUMERIC(12,2) CHECK (salary >= 0),
    employment_status          VARCHAR(50) DEFAULT 'ACTIVE'
);

-- ------------------------------------------------------------
-- STEP 5: Create supplier and category tables
-- ------------------------------------------------------------
CREATE TABLE suppliers (
    supplier_id              SERIAL PRIMARY KEY,
    supplier_name              VARCHAR(200) NOT NULL,
    contact_email                VARCHAR(255),
    contact_phone                VARCHAR(50),
    country_of_origin             VARCHAR(100),
    reliability_score              NUMERIC(3,2) DEFAULT 5.00
);

CREATE TABLE categories (
    category_id                SERIAL PRIMARY KEY,
    category_name                 VARCHAR(150) NOT NULL UNIQUE,
    category_description           TEXT,
    parent_category_id               INTEGER REFERENCES categories(category_id)
);

-- ------------------------------------------------------------
-- STEP 6: Create product and customer tables
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id                   SERIAL PRIMARY KEY,
    category_id                    INTEGER REFERENCES categories(category_id),
    supplier_id                     INTEGER REFERENCES suppliers(supplier_id),
    product_name                      VARCHAR(200) NOT NULL,
    unit_price                          NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity                        INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued                         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                                TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id                     SERIAL PRIMARY KEY,
    full_name                          VARCHAR(200) NOT NULL,
    email                                 VARCHAR(255) UNIQUE NOT NULL,
    phone_number                           VARCHAR(50),
    shipping_address                         TEXT,
    loyalty_points                             INTEGER DEFAULT 0,
    registered_on                                TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 7: Create orders and order_items tables
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id                         SERIAL PRIMARY KEY,
    customer_id                        INTEGER REFERENCES customers(customer_id),
    employee_id                          INTEGER REFERENCES employees(employee_id),
    order_date                             TIMESTAMP NOT NULL DEFAULT NOW(),
    order_status                             VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount                               NUMERIC(14,2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id                       SERIAL PRIMARY KEY,
    order_id                               INTEGER REFERENCES orders(order_id),
    product_id                               INTEGER REFERENCES products(product_id),
    quantity_ordered                           INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase                       NUMERIC(10,2) NOT NULL,
    line_total                                     NUMERIC(14,2) GENERATED ALWAYS AS (quantity_ordered * unit_price_at_purchase) STORED
);

-- ------------------------------------------------------------
-- STEP 8: Create inventory and audit_log tables
-- ------------------------------------------------------------
CREATE TABLE inventory (
    inventory_id                           SERIAL PRIMARY KEY,
    product_id                               INTEGER REFERENCES products(product_id),
    warehouse_location                          VARCHAR(150) NOT NULL,
    quantity_on_hand                              INTEGER NOT NULL DEFAULT 0,
    last_restocked_at                               TIMESTAMP DEFAULT NOW()
);

CREATE TABLE audit_log (
    log_id                                  SERIAL PRIMARY KEY,
    affected_table_name                        VARCHAR(150) NOT NULL,
    performed_action                             VARCHAR(50) NOT NULL,
    changed_by_user                                VARCHAR(150),
    changed_at_timestamp                             TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data_snapshot                                  TEXT,
    new_data_snapshot                                    TEXT
);

-- ------------------------------------------------------------
-- STEP 9: Grant schema usage to all created users
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_user;
GRANT USAGE ON SCHEMA public TO sales_app_user;
GRANT USAGE ON SCHEMA public TO readonly_analyst_user;
GRANT USAGE ON SCHEMA public TO inventory_manager_user;

-- ------------------------------------------------------------
-- STEP 10: Grant privileges for HR Admin (departments/employees)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT ON audit_log TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_user;

-- ------------------------------------------------------------
-- STEP 11: Grant privileges for Sales App (customers/orders/order_items)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON customers TO sales_app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_app_user;
GRANT SELECT ON products TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO sales_app_user;

-- ------------------------------------------------------------
-- STEP 12: Grant privileges for Inventory Manager (products/suppliers/inventory)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO inventory_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO inventory_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO inventory_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO inventory_manager_user;

-- ------------------------------------------------------------
-- STEP 13: Grant read-only privileges for Analyst across all tables
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_analyst_user;
GRANT SELECT ON employees TO readonly_analyst_user;
GRANT SELECT ON suppliers TO readonly_analyst_user;
GRANT SELECT ON categories TO readonly_analyst_user;
GRANT SELECT ON products TO readonly_analyst_user;
GRANT SELECT ON customers TO readonly_analyst_user;
GRANT SELECT ON orders TO readonly_analyst_user;
GRANT SELECT ON order_items TO readonly_analyst_user;
GRANT SELECT ON inventory TO readonly_analyst_user;
GRANT SELECT ON audit_log TO readonly_analyst_user;

-- ------------------------------------------------------------
-- STEP 14: Additional indexes for frequently queried columns
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_supplier_id ON products(supplier_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(affected_table_name);