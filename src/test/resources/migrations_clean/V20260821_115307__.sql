-- =========================================================
-- COMPLEX MULTI-TABLE MIGRATION SCRIPT FOR POSTGRESQL 16
-- Creates a secondary database, application roles/users,
-- a full relational schema and applies granular permissions.
-- =========================================================

-- ---------------------------------------------------------
-- 1. CREATE A DEDICATED ANALYTICS DATABASE (occasional extra db)
-- ---------------------------------------------------------
DROP DATABASE IF EXISTS shop_analytics_db;
CREATE DATABASE shop_analytics_db;

-- ---------------------------------------------------------
-- 2. CREATE / RECREATE APPLICATION ROLES AND USERS
-- ---------------------------------------------------------
DROP ROLE IF EXISTS shop_admin_role;
CREATE ROLE shop_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS shop_writer_role;
CREATE ROLE shop_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS shop_reader_role;
CREATE ROLE shop_reader_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS shop_reporting_role;
CREATE ROLE shop_reporting_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ---------------------------------------------------------
-- 3. DROP EXISTING TABLES IN SAFE DEPENDENCY ORDER
-- ---------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;

-- ---------------------------------------------------------
-- 4. CREATE CORE TABLES
-- ---------------------------------------------------------

CREATE TABLE categories (
    category_id         BIGSERIAL PRIMARY KEY,
    category_name       VARCHAR(120) NOT NULL UNIQUE,
    category_description TEXT,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE suppliers (
    supplier_id         BIGSERIAL PRIMARY KEY,
    supplier_name       VARCHAR(150) NOT NULL,
    contact_email       VARCHAR(150) NOT NULL UNIQUE,
    contact_phone       VARCHAR(30),
    country             VARCHAR(80),
    rating              NUMERIC(3,2) DEFAULT 0.00 CHECK (rating >= 0 AND rating <= 5),
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id         BIGSERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    date_of_birth       DATE,
    loyalty_points      INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    is_vip              BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE addresses (
    address_id          BIGSERIAL PRIMARY KEY,
    customer_id         BIGINT NOT NULL,
    street_line1        VARCHAR(200) NOT NULL,
    street_line2        VARCHAR(200),
    city                VARCHAR(100) NOT NULL,
    state_province      VARCHAR(100),
    postal_code         VARCHAR(20) NOT NULL,
    country             VARCHAR(80) NOT NULL,
    is_primary          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id         BIGSERIAL PRIMARY KEY,
    full_name           VARCHAR(150) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    department          VARCHAR(100) NOT NULL DEFAULT 'GENERAL',
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    manager_id          BIGINT,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id          BIGSERIAL PRIMARY KEY,
    product_name        VARCHAR(200) NOT NULL,
    category_id         BIGINT NOT NULL,
    supplier_id          BIGINT NOT NULL,
    unit_price          NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity      INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued     BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id            BIGSERIAL PRIMARY KEY,
    customer_id         BIGINT NOT NULL,
    employee_id         BIGINT,
    order_status        VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    order_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    shipping_address_id BIGINT,
    total_amount        NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE order_items (
    order_item_id        BIGSERIAL PRIMARY KEY,
    order_id             BIGINT NOT NULL,
    product_id           BIGINT NOT NULL,
    quantity              INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_order  NUMERIC(12,2) NOT NULL CHECK (unit_price_at_order >= 0),
    line_total           NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE payments (
    payment_id           BIGSERIAL PRIMARY KEY,
    order_id              BIGINT NOT NULL,
    payment_method        VARCHAR(30) NOT NULL CHECK (payment_method IN ('CREDIT_CARD','DEBIT_CARD','PAYPAL','BANK_TRANSFER','CASH')),
    payment_amount         NUMERIC(14,2) NOT NULL CHECK (payment_amount >= 0),
    payment_status         VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (payment_status IN ('PENDING','COMPLETED','FAILED','REFUNDED')),
    paid_at                 TIMESTAMP WITHOUT TIME ZONE,
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE reviews (
    review_id             BIGSERIAL PRIMARY KEY,
    product_id             BIGINT NOT NULL,
    customer_id            BIGINT NOT NULL,
    rating                  SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text             TEXT,
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------
-- 5. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ---------------------------------------------------------
ALTER TABLE addresses
    ADD CONSTRAINT fk_addresses_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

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

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_shipping_address
    FOREIGN KEY (shipping_address_id) REFERENCES addresses (address_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE payments
    ADD CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_product
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

-- ---------------------------------------------------------
-- 6. GRANT SCHEMA USAGE TO ALL ROLES
-- ---------------------------------------------------------
GRANT USAGE ON SCHEMA public TO shop_writer_role;
GRANT USAGE ON SCHEMA public TO shop_reader_role;
GRANT USAGE ON SCHEMA public TO shop_reporting_role;

-- ---------------------------------------------------------
-- 7. GRANT TABLE-LEVEL PERMISSIONS
-- ---------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO shop_admin_role;

GRANT SELECT, INSERT, UPDATE ON categories, suppliers, customers, addresses, employees, products, orders, order_items, payments, reviews TO shop_writer_role;

GRANT SELECT ON categories, suppliers, customers, addresses, employees, products, orders, order_items, payments, reviews TO shop_reader_role;

GRANT SELECT ON orders, order_items, payments, products, categories TO shop_reporting_role;

-- ---------------------------------------------------------
-- 8. GRANT SEQUENCE USAGE FOR WRITER ROLE
-- ---------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_admin_role;

-- ---------------------------------------------------------
-- 9. REVOKE UNSAFE DEFAULT PRIVILEGES FROM READERS
-- ---------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON categories, suppliers, customers, addresses, employees, products, orders, order_items, payments, reviews FROM shop_reader_role;
REVOKE INSERT, UPDATE, DELETE ON orders, order_items, payments, products, categories FROM shop_reporting_role;