-- ============================================================================
-- Migration: Complex Schema Creation with Users, Roles, and Permissions
-- Target: PostgreSQL 16
-- Description: Creates a multi-table business schema (departments, employees,
--              customers, products, orders, order_items, audit_log), along
--              with dedicated database roles/users and fine grained grants.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: Cleanup existing tables (idempotent re-run support)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS public.order_items CASCADE;
DROP TABLE IF EXISTS public.orders CASCADE;
DROP TABLE IF EXISTS public.audit_log CASCADE;
DROP TABLE IF EXISTS public.products CASCADE;
DROP TABLE IF EXISTS public.customers CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;

-- ----------------------------------------------------------------------------
-- SECTION 2: Table Creation - departments
-- ----------------------------------------------------------------------------
CREATE TABLE public.departments (
    department_id       BIGINT NOT NULL,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL,
    location_city       VARCHAR(100),
    location_country    VARCHAR(100),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

-- ----------------------------------------------------------------------------
-- SECTION 3: Table Creation - employees
-- ----------------------------------------------------------------------------
CREATE TABLE public.employees (
    employee_id         BIGINT NOT NULL,
    department_id        BIGINT NOT NULL,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(120),
    annual_salary        NUMERIC(12,2) NOT NULL DEFAULT 0,
    manager_id           BIGINT,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email_address),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES public.departments (department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id)
        REFERENCES public.employees (employee_id) ON DELETE RESTRICT
);

-- ----------------------------------------------------------------------------
-- SECTION 4: Table Creation - customers
-- ----------------------------------------------------------------------------
CREATE TABLE public.customers (
    customer_id          BIGINT NOT NULL,
    full_name             VARCHAR(200) NOT NULL,
    email_address         VARCHAR(255) NOT NULL,
    phone_number          VARCHAR(30),
    billing_address_line1 VARCHAR(255),
    billing_address_line2 VARCHAR(255),
    billing_city          VARCHAR(100),
    billing_postal_code   VARCHAR(20),
    billing_country       VARCHAR(100),
    loyalty_points        INTEGER NOT NULL DEFAULT 0,
    registered_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email_address)
);

-- ----------------------------------------------------------------------------
-- SECTION 5: Table Creation - products
-- ----------------------------------------------------------------------------
CREATE TABLE public.products (
    product_id           BIGINT NOT NULL,
    product_sku           VARCHAR(64) NOT NULL,
    product_name          VARCHAR(200) NOT NULL,
    product_description   TEXT,
    unit_price             NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity         INTEGER NOT NULL DEFAULT 0,
    reorder_threshold      INTEGER NOT NULL DEFAULT 10,
    manufacturer_name      VARCHAR(150),
    is_discontinued        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (product_sku)
);

-- ----------------------------------------------------------------------------
-- SECTION 6: Table Creation - orders
-- ----------------------------------------------------------------------------
CREATE TABLE public.orders (
    order_id              BIGINT NOT NULL,
    customer_id            BIGINT NOT NULL,
    handled_by_employee_id BIGINT,
    order_status           VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_placed_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at              TIMESTAMP WITHOUT TIME ZONE,
    delivered_at             TIMESTAMP WITHOUT TIME ZONE,
    total_amount             NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_address_line1  VARCHAR(255),
    shipping_city            VARCHAR(100),
    shipping_country         VARCHAR(100),
    notes                     TEXT,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee FOREIGN KEY (handled_by_employee_id)
        REFERENCES public.employees (employee_id) ON DELETE RESTRICT
);

-- ----------------------------------------------------------------------------
-- SECTION 7: Table Creation - order_items
-- ----------------------------------------------------------------------------
CREATE TABLE public.order_items (
    order_item_id         BIGINT NOT NULL,
    order_id               BIGINT NOT NULL,
    product_id             BIGINT NOT NULL,
    quantity_ordered        INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order       NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total_amount        NUMERIC(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES public.products (product_id) ON DELETE RESTRICT
);

-- ----------------------------------------------------------------------------
-- SECTION 8: Table Creation - audit_log
-- ----------------------------------------------------------------------------
CREATE TABLE public.audit_log (
    audit_log_id           BIGINT NOT NULL,
    table_name_affected     VARCHAR(100) NOT NULL,
    operation_type           VARCHAR(20) NOT NULL,
    record_primary_key       BIGINT,
    changed_by_username       VARCHAR(100),
    change_description         TEXT,
    changed_at                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_log_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 9: Indexes for performance
-- ----------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON public.employees (department_id);
CREATE INDEX idx_employees_manager_id ON public.employees (manager_id);
CREATE INDEX idx_orders_customer_id ON public.orders (customer_id);
CREATE INDEX idx_orders_employee_id ON public.orders (handled_by_employee_id);
CREATE INDEX idx_order_items_order_id ON public.order_items (order_id);
CREATE INDEX idx_order_items_product_id ON public.order_items (product_id);
CREATE INDEX idx_audit_log_table_name ON public.audit_log (table_name_affected);

-- ----------------------------------------------------------------------------
-- SECTION 10: Role and User Cleanup (idempotent re-run support)
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_read_only_user;
DROP ROLE IF EXISTS app_read_write_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS role_readonly_access;
DROP ROLE IF EXISTS role_readwrite_access;
DROP ROLE IF EXISTS role_full_admin_access;

-- ----------------------------------------------------------------------------
-- SECTION 11: Role Creation (group roles without login)
-- ----------------------------------------------------------------------------
CREATE ROLE role_readonly_access NOLOGIN;
CREATE ROLE role_readwrite_access NOLOGIN;
CREATE ROLE role_full_admin_access NOLOGIN;

-- ----------------------------------------------------------------------------
-- SECTION 12: User Creation (login roles with password)
-- ----------------------------------------------------------------------------
CREATE USER app_read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 13: Assign Users to Group Roles
-- ----------------------------------------------------------------------------
GRANT role_readonly_access TO app_read_only_user;
GRANT role_readwrite_access TO app_read_write_user;
GRANT role_full_admin_access TO app_admin_user;

-- ----------------------------------------------------------------------------
-- SECTION 14: Grant Schema Usage
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO role_readonly_access;
GRANT USAGE ON SCHEMA public TO role_readwrite_access;
GRANT USAGE, CREATE ON SCHEMA public TO role_full_admin_access;

-- ----------------------------------------------------------------------------
-- SECTION 15: Grant Table Privileges - Read Only Role
-- ----------------------------------------------------------------------------
GRANT SELECT ON public.departments TO role_readonly_access;
GRANT SELECT ON public.employees TO role_readonly_access;
GRANT SELECT ON public.customers TO role_readonly_access;
GRANT SELECT ON public.products TO role_readonly_access;
GRANT SELECT ON public.orders TO role_readonly_access;
GRANT SELECT ON public.order_items TO role_readonly_access;
GRANT SELECT ON public.audit_log TO role_readonly_access;

-- ----------------------------------------------------------------------------
-- SECTION 16: Grant Table Privileges - Read/Write Role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON public.departments TO role_readwrite_access;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.employees TO role_readwrite_access;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.customers TO role_readwrite_access;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.products TO role_readwrite_access;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.orders TO role_readwrite_access;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.order_items TO role_readwrite_access;
GRANT SELECT, INSERT ON public.audit_log TO role_readwrite_access;

-- ----------------------------------------------------------------------------
-- SECTION 17: Grant Table Privileges - Full Admin Role
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON public.departments TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.employees TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.customers TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.products TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.orders TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.order_items TO role_full_admin_access;
GRANT ALL PRIVILEGES ON public.audit_log TO role_full_admin_access;

-- ----------------------------------------------------------------------------
-- SECTION 18: Sequence Privileges (needed for BIGINT identity-less inserts)
-- ----------------------------------------------------------------------------
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO role_readwrite_access;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO role_full_admin_access;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO role_readonly_access;

-- ----------------------------------------------------------------------------
-- SECTION 19: Revoke dangerous default public privileges
-- ----------------------------------------------------------------------------
REVOKE ALL ON public.departments FROM PUBLIC;
REVOKE ALL ON public.employees FROM PUBLIC;
REVOKE ALL ON public.customers FROM PUBLIC;
REVOKE ALL ON public.products FROM PUBLIC;
REVOKE ALL ON public.orders FROM PUBLIC;
REVOKE ALL ON public.order_items FROM PUBLIC;
REVOKE ALL ON public.audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 20: Additional structural change via ALTER TABLE (non view relation)
-- ----------------------------------------------------------------------------
ALTER TABLE public.employees ADD COLUMN employment_type VARCHAR(30) NOT NULL DEFAULT 'FULL_TIME';
ALTER TABLE public.customers ADD COLUMN preferred_language VARCHAR(10) NOT NULL DEFAULT 'en';
ALTER TABLE public.orders ADD COLUMN currency_code VARCHAR(10) NOT NULL DEFAULT 'USD';