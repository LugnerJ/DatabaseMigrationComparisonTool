-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: Multi-Table Schema with Users and Permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEANUP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS shipping_addresses;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;

-- ----------------------------------------------------------------------------
-- SECTION 2: CLEANUP EXISTING ROLES / USERS
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_auditor_role;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_auditor_user;

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE CORE TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE categories (
    category_id            BIGSERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL UNIQUE,
    category_description   TEXT,
    parent_category_id     BIGINT REFERENCES categories(category_id),
    is_active_flag         BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp   TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at_timestamp   TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE suppliers (
    supplier_id            BIGSERIAL PRIMARY KEY,
    supplier_name          VARCHAR(200) NOT NULL,
    contact_email_address  VARCHAR(255) NOT NULL UNIQUE,
    contact_phone_number   VARCHAR(50),
    supplier_country_code  CHAR(2) NOT NULL DEFAULT 'US',
    supplier_rating_score  NUMERIC(3,2) DEFAULT 0.00,
    created_at_timestamp   TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id             BIGSERIAL PRIMARY KEY,
    product_sku_code       VARCHAR(64) NOT NULL UNIQUE,
    product_display_name   VARCHAR(255) NOT NULL,
    product_long_description TEXT,
    category_id            BIGINT NOT NULL REFERENCES categories(category_id),
    supplier_id             BIGINT REFERENCES suppliers(supplier_id),
    unit_price_amount        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    currency_code_value       CHAR(3) NOT NULL DEFAULT 'USD',
    stock_quantity_available  INTEGER NOT NULL DEFAULT 0,
    is_discontinued_flag       BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp        TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at_timestamp         TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id                BIGSERIAL PRIMARY KEY,
    customer_first_name        VARCHAR(100) NOT NULL,
    customer_last_name         VARCHAR(100) NOT NULL,
    customer_email_address     VARCHAR(255) NOT NULL UNIQUE,
    customer_phone_number      VARCHAR(50),
    customer_date_of_birth     DATE,
    customer_loyalty_points    INTEGER NOT NULL DEFAULT 0,
    is_email_verified_flag     BOOLEAN NOT NULL DEFAULT FALSE,
    account_created_at         TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id                 BIGSERIAL PRIMARY KEY,
    employee_full_name          VARCHAR(200) NOT NULL,
    employee_email_address      VARCHAR(255) NOT NULL UNIQUE,
    employee_job_title          VARCHAR(150),
    employee_department_name    VARCHAR(150),
    supervisor_employee_id      BIGINT REFERENCES employees(employee_id),
    employee_hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary_amount      NUMERIC(12,2),
    is_currently_employed_flag  BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id                    BIGSERIAL PRIMARY KEY,
    customer_id                 BIGINT NOT NULL REFERENCES customers(customer_id),
    handled_by_employee_id      BIGINT REFERENCES employees(employee_id),
    order_status_value           VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total_amount            NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_currency_code_value      CHAR(3) NOT NULL DEFAULT 'USD',
    order_placed_at_timestamp       TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    order_updated_at_timestamp       TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE shipping_addresses (
    shipping_address_id         BIGSERIAL PRIMARY KEY,
    order_id                    BIGINT NOT NULL REFERENCES orders(order_id),
    recipient_full_name         VARCHAR(200) NOT NULL,
    address_line_one            VARCHAR(255) NOT NULL,
    address_line_two            VARCHAR(255),
    city_name_value              VARCHAR(150) NOT NULL,
    state_or_province_value      VARCHAR(150),
    postal_code_value            VARCHAR(30) NOT NULL,
    country_code_value            CHAR(2) NOT NULL DEFAULT 'US'
);

CREATE TABLE order_items (
    order_item_id                BIGSERIAL PRIMARY KEY,
    order_id                     BIGINT NOT NULL REFERENCES orders(order_id),
    product_id                   BIGINT NOT NULL REFERENCES products(product_id),
    item_quantity_ordered          INTEGER NOT NULL DEFAULT 1,
    item_unit_price_amount          NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    item_discount_percentage         NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_item_total_amount            NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE payments (
    payment_id                    BIGSERIAL PRIMARY KEY,
    order_id                      BIGINT NOT NULL REFERENCES orders(order_id),
    payment_method_type            VARCHAR(50) NOT NULL,
    payment_status_value            VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_amount_value              NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    payment_processed_at_timestamp     TIMESTAMP WITH TIME ZONE,
    payment_transaction_reference        VARCHAR(255)
);

CREATE TABLE inventory_transactions (
    inventory_transaction_id       BIGSERIAL PRIMARY KEY,
    product_id                     BIGINT NOT NULL REFERENCES products(product_id),
    transaction_type_value          VARCHAR(50) NOT NULL,
    transaction_quantity_delta        INTEGER NOT NULL DEFAULT 0,
    transaction_reason_description     TEXT,
    performed_by_employee_id           BIGINT REFERENCES employees(employee_id),
    transaction_created_at_timestamp     TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_logs (
    audit_log_id                    BIGSERIAL PRIMARY KEY,
    affected_table_name              VARCHAR(150) NOT NULL,
    affected_record_identifier         BIGINT NOT NULL,
    performed_action_type               VARCHAR(50) NOT NULL,
    action_performed_by_user_name         VARCHAR(150) NOT NULL,
    action_detail_description              TEXT,
    action_logged_at_timestamp              TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 4: ADD EXTRA COLUMN CONSTRAINTS VIA ALTER TABLE (AUTOCOMMIT SAFE)
-- ----------------------------------------------------------------------------
ALTER TABLE products ADD COLUMN IF NOT EXISTS last_restocked_at_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_contact_channel VARCHAR(50) DEFAULT 'EMAIL';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS internal_notes_text TEXT;

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE ROLES (GROUP-LEVEL PERMISSIONS)
-- ----------------------------------------------------------------------------
CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_writer_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_auditor_role NOLOGIN;

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE LOGIN USERS AND ASSIGN TO ROLES
-- ----------------------------------------------------------------------------
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin_role TO app_admin_user;
GRANT app_writer_role TO app_writer_user;
GRANT app_readonly_role TO app_readonly_user;
GRANT app_auditor_role TO app_auditor_user;

-- ----------------------------------------------------------------------------
-- SECTION 7: GRANT TABLE-LEVEL PERMISSIONS TO ROLES
-- ----------------------------------------------------------------------------

-- Admin role: full control over all tables
GRANT ALL PRIVILEGES ON TABLE categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE suppliers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE shipping_addresses TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE payments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin_role;

-- Writer role: can read and modify business data, but not audit logs
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_addresses TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_transactions TO app_writer_role;

-- Readonly role: can only read business data
GRANT SELECT ON TABLE categories TO app_readonly_role;
GRANT SELECT ON TABLE suppliers TO app_readonly_role;
GRANT SELECT ON TABLE products TO app_readonly_role;
GRANT SELECT ON TABLE customers TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE orders TO app_readonly_role;
GRANT SELECT ON TABLE shipping_addresses TO app_readonly_role;
GRANT SELECT ON TABLE order_items TO app_readonly_role;
GRANT SELECT ON TABLE payments TO app_readonly_role;
GRANT SELECT ON TABLE inventory_transactions TO app_readonly_role;

-- Auditor role: can only read audit logs and insert new audit entries
GRANT SELECT, INSERT ON TABLE audit_logs TO app_auditor_role;
GRANT SELECT ON TABLE orders TO app_auditor_role;
GRANT SELECT ON TABLE payments TO app_auditor_role;
GRANT SELECT ON TABLE customers TO app_auditor_role;

-- ----------------------------------------------------------------------------
-- SECTION 8: REVOKE UNWANTED DEFAULT PRIVILEGES FROM PUBLIC
-- ----------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE suppliers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipping_addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 9: GRANT USAGE ON SEQUENCES FOR WRITE-CAPABLE ROLES
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE shipping_addresses_shipping_address_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE payments_payment_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE inventory_transactions_inventory_transaction_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO app_auditor_role;