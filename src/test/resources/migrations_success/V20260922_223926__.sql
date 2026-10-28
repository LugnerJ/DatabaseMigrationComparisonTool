-- ============================================================
-- MIGRATION: Full schema, roles, users and permission setup
-- ============================================================

-- ------------------------------------------------------------
-- 1. CLEANUP EXISTING OBJECTS (TABLES) IF THEY EXIST
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- ------------------------------------------------------------
-- 2. CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    department_id        BIGINT NOT NULL,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id           BIGINT NULL,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE suppliers (
    supplier_id          BIGSERIAL PRIMARY KEY,
    supplier_name        VARCHAR(200) NOT NULL,
    contact_email        VARCHAR(255) NOT NULL,
    contact_phone        VARCHAR(50),
    address_line_one     VARCHAR(255),
    address_line_two     VARCHAR(255),
    city_name            VARCHAR(100),
    country_name         VARCHAR(100),
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id          BIGSERIAL PRIMARY KEY,
    category_name        VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id   BIGINT NULL,
    description_text     TEXT,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE RESTRICT
);

CREATE TABLE products (
    product_id           BIGSERIAL PRIMARY KEY,
    product_sku          VARCHAR(64) NOT NULL UNIQUE,
    product_name         VARCHAR(255) NOT NULL,
    category_id          BIGINT NOT NULL,
    supplier_id          BIGINT NOT NULL,
    unit_price           NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage  NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    is_discontinued      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE RESTRICT,
    CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id) ON DELETE RESTRICT
);

CREATE TABLE warehouses (
    warehouse_id         BIGSERIAL PRIMARY KEY,
    warehouse_name       VARCHAR(150) NOT NULL,
    location_city        VARCHAR(100) NOT NULL,
    location_country     VARCHAR(100) NOT NULL,
    capacity_units        INTEGER NOT NULL DEFAULT 0,
    manager_employee_id  BIGINT NULL,
    CONSTRAINT fk_warehouses_manager FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE inventory (
    inventory_id         BIGSERIAL PRIMARY KEY,
    product_id           BIGINT NOT NULL,
    warehouse_id         BIGINT NOT NULL,
    quantity_on_hand     INTEGER NOT NULL DEFAULT 0,
    reorder_threshold    INTEGER NOT NULL DEFAULT 10,
    last_restock_date    DATE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE,
    CONSTRAINT uq_inventory_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE customers (
    customer_id          BIGSERIAL PRIMARY KEY,
    full_name            VARCHAR(255) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(50),
    registration_date    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points       INTEGER NOT NULL DEFAULT 0,
    is_vip_customer      BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id             BIGSERIAL PRIMARY KEY,
    customer_id          BIGINT NOT NULL,
    employee_id          BIGINT NULL,
    order_status         VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date         TIMESTAMP WITHOUT TIME ZONE,
    total_amount         NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address     VARCHAR(255),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id        BIGSERIAL PRIMARY KEY,
    order_id             BIGINT NOT NULL,
    product_id           BIGINT NOT NULL,
    quantity_ordered     INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order  NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total_amount    NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT
);

CREATE TABLE reviews (
    review_id            BIGSERIAL PRIMARY KEY,
    product_id           BIGINT NOT NULL,
    customer_id          BIGINT NOT NULL,
    rating_value         SMALLINT NOT NULL DEFAULT 5,
    review_title         VARCHAR(200),
    review_body_text     TEXT,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

CREATE TABLE audit_log (
    audit_log_id         BIGSERIAL PRIMARY KEY,
    table_name_affected  VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL,
    performed_by         VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    performed_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values_text      TEXT,
    new_values_text      TEXT
);

-- ------------------------------------------------------------
-- 3. ADDITIONAL COLUMNS VIA ALTER TABLE (AUTOCOMMIT-STYLE DDL)
-- ------------------------------------------------------------
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kilograms NUMERIC(8,3) NOT NULL DEFAULT 0.000;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(20) NOT NULL DEFAULT 'en';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD';

-- ------------------------------------------------------------
-- 4. ROLES CLEANUP AND CREATION
-- ------------------------------------------------------------
DROP ROLE IF EXISTS role_app_admin;
DROP ROLE IF EXISTS role_app_readwrite;
DROP ROLE IF EXISTS role_app_readonly;
DROP ROLE IF EXISTS role_app_auditor;

CREATE ROLE role_app_admin NOSUPERUSER CREATEDB CREATEROLE INHERIT LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE role_app_readwrite NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT NOLOGIN;
CREATE ROLE role_app_readonly NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT NOLOGIN;
CREATE ROLE role_app_auditor NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT NOLOGIN;

-- ------------------------------------------------------------
-- 5. USERS CLEANUP AND CREATION
-- ------------------------------------------------------------
DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS app_reporting_user;
DROP USER IF EXISTS app_support_user;

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER app_support_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

-- ------------------------------------------------------------
-- 6. ROLE MEMBERSHIP ASSIGNMENTS
-- ------------------------------------------------------------
GRANT role_app_admin TO app_admin_user;
GRANT role_app_readwrite TO app_service_user;
GRANT role_app_readonly TO app_reporting_user;
GRANT role_app_auditor TO app_support_user;

-- ------------------------------------------------------------
-- 7. TABLE PERMISSIONS FOR READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON departments, employees, suppliers, categories, products, warehouses, inventory, customers, orders, order_items, reviews TO role_app_readonly;

-- ------------------------------------------------------------
-- 8. TABLE PERMISSIONS FOR READWRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, suppliers, categories, products, warehouses, inventory, customers, orders, order_items, reviews TO role_app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO role_app_readwrite;

-- ------------------------------------------------------------
-- 9. TABLE PERMISSIONS FOR AUDITOR ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT ON audit_log TO role_app_auditor;
GRANT SELECT ON departments, employees, orders, order_items, customers TO role_app_auditor;

-- ------------------------------------------------------------
-- 10. FULL PRIVILEGES FOR ADMIN ROLE
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments, employees, suppliers, categories, products, warehouses, inventory, customers, orders, order_items, reviews, audit_log TO role_app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO role_app_admin;

-- ------------------------------------------------------------
-- 11. REVOKE DEFAULT PUBLIC PRIVILEGES FOR SECURITY HARDENING
-- ------------------------------------------------------------
REVOKE ALL ON departments, employees, suppliers, categories, products, warehouses, inventory, customers, orders, order_items, reviews, audit_log FROM PUBLIC;