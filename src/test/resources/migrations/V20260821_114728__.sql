-- =========================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, a new database, multiple related tables,
-- constraints and grants permissions accordingly.
-- =========================================================

-- -----------------------------
-- SECTION 1: ROLES / USERS
-- -----------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- -----------------------------
-- SECTION 2: NEW DATABASE
-- -----------------------------
DROP DATABASE IF EXISTS company_analytics;

COMMIT;

CREATE DATABASE company_analytics OWNER app_admin;

COMMIT;

-- NOTE: The following sections (3 onward) are intended to be executed
-- while connected to the "company_analytics" database. Since a plain
-- SQL script cannot switch database connections (the psql "\c" meta
-- command is not valid SQL), please connect to "company_analytics"
-- before running the remainder of this script.

-- -----------------------------
-- SECTION 3: DROP EXISTING TABLES (in dependency-safe order)
-- -----------------------------
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_suppliers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

COMMIT;

-- -----------------------------
-- SECTION 4: CORE TABLES
-- -----------------------------
CREATE TABLE customers (
    customer_id        SERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    date_of_birth       DATE,
    loyalty_points      INTEGER NOT NULL DEFAULT 0,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE addresses (
    address_id          SERIAL PRIMARY KEY,
    customer_id         INTEGER NOT NULL,
    street_line1        VARCHAR(150) NOT NULL,
    street_line2        VARCHAR(150),
    city                VARCHAR(100) NOT NULL,
    state_province      VARCHAR(100),
    postal_code         VARCHAR(20) NOT NULL,
    country             VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    is_primary          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id         SERIAL PRIMARY KEY,
    category_name       VARCHAR(120) NOT NULL UNIQUE,
    parent_category_id  INTEGER,
    description         TEXT,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id         SERIAL PRIMARY KEY,
    supplier_name       VARCHAR(150) NOT NULL,
    contact_email       VARCHAR(255),
    contact_phone       VARCHAR(30),
    country             VARCHAR(100),
    rating               NUMERIC(3,2) DEFAULT 0.00,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    category_id          INTEGER NOT NULL,
    product_name         VARCHAR(200) NOT NULL,
    sku                   VARCHAR(64) NOT NULL UNIQUE,
    unit_price            NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity         INTEGER NOT NULL DEFAULT 0,
    weight_kg              NUMERIC(8,3),
    is_discontinued        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_suppliers (
    product_supplier_id     SERIAL PRIMARY KEY,
    product_id                INTEGER NOT NULL,
    supplier_id                INTEGER NOT NULL,
    supply_price                 NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    lead_time_days                INTEGER NOT NULL DEFAULT 7,
    created_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_product_supplier UNIQUE (product_id, supplier_id)
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    full_name              VARCHAR(150) NOT NULL,
    department              VARCHAR(100) NOT NULL DEFAULT 'General',
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                   NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id                INTEGER,
    created_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id              SERIAL PRIMARY KEY,
    customer_id             INTEGER NOT NULL,
    order_status             VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date                 TIMESTAMP,
    total_amount                  NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    payment_method                  VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD',
    created_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id           SERIAL PRIMARY KEY,
    order_id                  INTEGER NOT NULL,
    product_id                  INTEGER NOT NULL,
    quantity                      INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase          NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage               NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total                          NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE reviews (
    review_id             SERIAL PRIMARY KEY,
    product_id              INTEGER NOT NULL,
    customer_id                INTEGER NOT NULL,
    rating                        INTEGER NOT NULL,
    review_text                     TEXT,
    review_date                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    inventory_log_id        SERIAL PRIMARY KEY,
    product_id                 INTEGER NOT NULL,
    employee_id                   INTEGER,
    change_quantity                  INTEGER NOT NULL,
    reason                              VARCHAR(150) NOT NULL DEFAULT 'ADJUSTMENT',
    log_date                              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- -----------------------------
-- SECTION 5: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT DDL)
-- -----------------------------
ALTER TABLE addresses
    ADD CONSTRAINT fk_addresses_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE product_suppliers
    ADD CONSTRAINT fk_product_suppliers_product
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

ALTER TABLE product_suppliers
    ADD CONSTRAINT fk_product_suppliers_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_product
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

ALTER TABLE inventory_logs
    ADD CONSTRAINT fk_inventory_logs_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory_logs
    ADD CONSTRAINT fk_inventory_logs_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

COMMIT;

-- -----------------------------
-- SECTION 6: PERMISSIONS
-- -----------------------------
REVOKE ALL ON DATABASE company_analytics FROM PUBLIC;

GRANT CONNECT ON DATABASE company_analytics TO app_admin, app_writer, app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    customers, addresses, categories, suppliers, products,
    product_suppliers, employees, orders, order_items,
    reviews, inventory_logs
TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON
    customers, addresses, categories, suppliers, products,
    product_suppliers, employees, orders, order_items,
    reviews, inventory_logs
TO app_reader;

COMMIT;