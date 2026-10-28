-- ============================================================================
-- COMPLEX MIGRATION SCRIPT FOR POSTGRESQL 16
-- Creates schema, tables, users, roles and permissions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: DROP EXISTING OBJECTS IF THEY EXIST (idempotent migration)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE ROLES (GROUP LEVEL) AND USERS (LOGIN LEVEL)
-- ----------------------------------------------------------------------------

CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_admin_role NOLOGIN;

CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly_role TO app_readonly_user;
GRANT app_readwrite_role TO app_readwrite_user;
GRANT app_admin_role TO app_admin_user;

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE TABLE - departments
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20) NOT NULL UNIQUE,
    department_budget       NUMERIC(18,2) DEFAULT 0.00,
    is_active_department    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp     TIMESTAMP WITHOUT TIME ZONE
);

-- ----------------------------------------------------------------------------
-- SECTION 4: CREATE TABLE - employees
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id                 BIGSERIAL PRIMARY KEY,
    department_id                BIGINT REFERENCES departments(department_id),
    first_name                  VARCHAR(100) NOT NULL,
    last_name                   VARCHAR(100) NOT NULL,
    email_address                VARCHAR(255) NOT NULL UNIQUE,
    phone_number                 VARCHAR(30),
    hire_date_value               DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount                 NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    manager_employee_id           BIGINT REFERENCES employees(employee_id),
    employment_status_description VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp           TIMESTAMP WITHOUT TIME ZONE
);

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE TABLE - customers
-- ----------------------------------------------------------------------------

CREATE TABLE customers (
    customer_id                    BIGSERIAL PRIMARY KEY,
    customer_full_name             VARCHAR(200) NOT NULL,
    customer_email_address          VARCHAR(255) NOT NULL UNIQUE,
    customer_phone_number            VARCHAR(30),
    customer_registration_source      VARCHAR(50) DEFAULT 'WEBSITE',
    customer_loyalty_points_balance    INTEGER NOT NULL DEFAULT 0,
    is_customer_verified              BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                TIMESTAMP WITHOUT TIME ZONE
);

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE TABLE - customer_addresses
-- ----------------------------------------------------------------------------

CREATE TABLE customer_addresses (
    customer_address_id              BIGSERIAL PRIMARY KEY,
    customer_id                       BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_one_text              VARCHAR(255) NOT NULL,
    address_line_two_text              VARCHAR(255),
    city_name                          VARCHAR(120) NOT NULL,
    state_or_province_name              VARCHAR(120),
    postal_code_value                   VARCHAR(20),
    country_name                        VARCHAR(120) NOT NULL DEFAULT 'UNKNOWN',
    is_default_shipping_address           BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing_address             BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 7: CREATE TABLE - product_categories
-- ----------------------------------------------------------------------------

CREATE TABLE product_categories (
    product_category_id            BIGSERIAL PRIMARY KEY,
    parent_category_id               BIGINT REFERENCES product_categories(product_category_id),
    category_name_value               VARCHAR(150) NOT NULL,
    category_description_text           TEXT,
    is_category_currently_active          BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 8: CREATE TABLE - products
-- ----------------------------------------------------------------------------

CREATE TABLE products (
    product_id                      BIGSERIAL PRIMARY KEY,
    product_category_id               BIGINT REFERENCES product_categories(product_category_id),
    product_sku_code                    VARCHAR(80) NOT NULL UNIQUE,
    product_display_name                 VARCHAR(255) NOT NULL,
    product_description_text               TEXT,
    unit_price_amount                       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    current_stock_quantity                    INTEGER NOT NULL DEFAULT 0,
    reorder_threshold_quantity                  INTEGER NOT NULL DEFAULT 10,
    is_product_currently_available                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                            TIMESTAMP WITHOUT TIME ZONE
);

-- ----------------------------------------------------------------------------
-- SECTION 9: CREATE TABLE - orders
-- ----------------------------------------------------------------------------

CREATE TABLE orders (
    order_id                          BIGSERIAL PRIMARY KEY,
    customer_id                        BIGINT NOT NULL REFERENCES customers(customer_id),
    employee_id                          BIGINT REFERENCES employees(employee_id),
    shipping_address_id                    BIGINT REFERENCES customer_addresses(customer_address_id),
    order_status_description                 VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total_amount_value                    NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    order_placed_at_timestamp                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_shipped_at_timestamp                       TIMESTAMP WITHOUT TIME ZONE,
    order_delivered_at_timestamp                       TIMESTAMP WITHOUT TIME ZONE,
    created_at_timestamp                                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                                 TIMESTAMP WITHOUT TIME ZONE
);

-- ----------------------------------------------------------------------------
-- SECTION 10: CREATE TABLE - order_items
-- ----------------------------------------------------------------------------

CREATE TABLE order_items (
    order_item_id                       BIGSERIAL PRIMARY KEY,
    order_id                              BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id                              BIGINT NOT NULL REFERENCES products(product_id),
    ordered_quantity_value                    INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order_time_value              NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_item_discount_amount_value               NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_item_total_amount_value                    NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    created_at_timestamp                              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 11: CREATE TABLE - audit_logs
-- ----------------------------------------------------------------------------

CREATE TABLE audit_logs (
    audit_log_id                         BIGSERIAL PRIMARY KEY,
    affected_table_name_value               VARCHAR(150) NOT NULL,
    affected_record_id_value                  BIGINT,
    performed_action_type_description            VARCHAR(50) NOT NULL,
    performed_by_user_name_value                   VARCHAR(150),
    action_details_text                              TEXT,
    action_occurred_at_timestamp                       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 12: CREATE INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_employee_id ON employees(manager_employee_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_products_product_category_id ON products(product_category_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_logs_affected_table_name_value ON audit_logs(affected_table_name_value);

-- ----------------------------------------------------------------------------
-- SECTION 13: GRANT SCHEMA LEVEL USAGE PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 14: GRANT TABLE LEVEL PERMISSIONS - READONLY ROLE
-- ----------------------------------------------------------------------------

GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON customer_addresses TO app_readonly_role;
GRANT SELECT ON product_categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 15: GRANT TABLE LEVEL PERMISSIONS - READWRITE ROLE
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 16: GRANT TABLE LEVEL PERMISSIONS - ADMIN ROLE (FULL ACCESS)
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 17: GRANT SEQUENCE USAGE PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 18: ALTER TABLE STATEMENTS - AUTO COMMIT, NON-VIEW RELATIONS ONLY
-- ----------------------------------------------------------------------------

ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_notes_text TEXT;

ALTER TABLE orders ADD COLUMN IF NOT EXISTS order_notes_text TEXT;

ALTER TABLE products ADD COLUMN IF NOT EXISTS product_weight_in_kilograms NUMERIC(10,3);

-- ----------------------------------------------------------------------------
-- SECTION 19: REVOKE UNWANTED PUBLIC PERMISSIONS FOR SECURITY HARDENING
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON customer_addresses FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;