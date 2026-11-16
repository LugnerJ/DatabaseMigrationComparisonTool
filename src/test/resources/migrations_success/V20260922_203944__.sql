-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, multiple related tables, and grants permissions
-- Idempotent: drops existing entities before creating them again
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLES / USERS
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS sales_app_user;
DROP ROLE IF EXISTS readonly_reporting_user;
DROP ROLE IF EXISTS audit_service_user;

CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE sales_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE audit_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (dependency-safe order)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS shipping_addresses;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: CREATE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id           SERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL UNIQUE,
    department_description  TEXT,
    annual_budget_amount     NUMERIC(14,2) DEFAULT 0.00,
    is_active_department     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id              SERIAL PRIMARY KEY,
    department_id            INTEGER REFERENCES departments(department_id),
    first_name_of_employee    VARCHAR(100) NOT NULL,
    last_name_of_employee     VARCHAR(100) NOT NULL,
    employee_email_address    VARCHAR(255) NOT NULL UNIQUE,
    employee_phone_number      VARCHAR(30),
    employee_hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary_amount      NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_currently_employed        BOOLEAN NOT NULL DEFAULT TRUE,
    manager_employee_id          INTEGER REFERENCES employees(employee_id),
    created_at_timestamp          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id                SERIAL PRIMARY KEY,
    customer_full_name          VARCHAR(200) NOT NULL,
    customer_email_address       VARCHAR(255) NOT NULL UNIQUE,
    customer_phone_number         VARCHAR(30),
    customer_registration_date     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    customer_loyalty_points_total   INTEGER NOT NULL DEFAULT 0,
    is_customer_account_active         BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE suppliers (
    supplier_id                 SERIAL PRIMARY KEY,
    supplier_company_name        VARCHAR(200) NOT NULL,
    supplier_contact_person_name   VARCHAR(150),
    supplier_email_address          VARCHAR(255),
    supplier_phone_number             VARCHAR(30),
    supplier_country_of_origin         VARCHAR(100),
    supplier_reliability_rating          NUMERIC(3,2) DEFAULT 5.00,
    created_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id             SERIAL PRIMARY KEY,
    category_name             VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id          INTEGER REFERENCES categories(category_id),
    category_description          TEXT
);

CREATE TABLE products (
    product_id                   SERIAL PRIMARY KEY,
    category_id                    INTEGER REFERENCES categories(category_id),
    supplier_id                     INTEGER REFERENCES suppliers(supplier_id),
    product_name                      VARCHAR(200) NOT NULL,
    product_description                 TEXT,
    product_unit_price                    NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    product_weight_in_kilograms             NUMERIC(8,3) DEFAULT 0.000,
    is_product_currently_available            BOOLEAN NOT NULL DEFAULT TRUE,
    product_created_at_timestamp                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE inventory (
    inventory_id                  SERIAL PRIMARY KEY,
    product_id                      INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_location_name           VARCHAR(150) NOT NULL,
    quantity_in_stock_units              INTEGER NOT NULL DEFAULT 0,
    minimum_stock_threshold_units          INTEGER NOT NULL DEFAULT 10,
    last_restocked_at_timestamp              TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE shipping_addresses (
    shipping_address_id           SERIAL PRIMARY KEY,
    customer_id                     INTEGER NOT NULL REFERENCES customers(customer_id),
    address_line_one                  VARCHAR(255) NOT NULL,
    address_line_two                    VARCHAR(255),
    city_name                             VARCHAR(120) NOT NULL,
    state_or_province_name                  VARCHAR(120),
    postal_code_value                         VARCHAR(20),
    country_name                                VARCHAR(100) NOT NULL,
    is_default_shipping_address                    BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id                       SERIAL PRIMARY KEY,
    customer_id                      INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id                        INTEGER REFERENCES employees(employee_id),
    shipping_address_id                   INTEGER REFERENCES shipping_addresses(shipping_address_id),
    order_placed_at_timestamp               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    order_status_description                  VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total_amount_value                     NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id                    SERIAL PRIMARY KEY,
    order_id                           INTEGER NOT NULL REFERENCES orders(order_id),
    product_id                           INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered_units                  INTEGER NOT NULL DEFAULT 1,
    unit_price_at_time_of_order                NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_item_total_amount                       NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE payments (
    payment_id                        SERIAL PRIMARY KEY,
    order_id                            INTEGER NOT NULL REFERENCES orders(order_id),
    payment_method_type                    VARCHAR(50) NOT NULL DEFAULT 'CREDIT_CARD',
    payment_amount_value                      NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    payment_processed_at_timestamp               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    payment_status_description                     VARCHAR(50) NOT NULL DEFAULT 'COMPLETED'
);

CREATE TABLE audit_log (
    audit_log_id                        SERIAL PRIMARY KEY,
    affected_table_name                    VARCHAR(100) NOT NULL,
    affected_record_id                        INTEGER,
    action_performed_type                        VARCHAR(20) NOT NULL,
    action_performed_by_user_name                   VARCHAR(150),
    action_performed_at_timestamp                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    additional_details_text                               TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: PERMISSIONS
-- ------------------------------------------------------------

REVOKE ALL ON departments, employees, customers, suppliers, categories,
    products, inventory, shipping_addresses, orders, order_items,
    payments, audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON departments, employees TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

GRANT SELECT, INSERT, UPDATE ON customers, suppliers, categories,
    products, inventory, shipping_addresses, orders, order_items, payments
    TO sales_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_app_user;

GRANT SELECT ON departments, employees, customers, suppliers, categories,
    products, inventory, shipping_addresses, orders, order_items, payments,
    audit_log TO readonly_reporting_user;

GRANT INSERT, SELECT ON audit_log TO audit_service_user;
GRANT USAGE, SELECT ON audit_log_audit_log_id_seq TO audit_service_user;