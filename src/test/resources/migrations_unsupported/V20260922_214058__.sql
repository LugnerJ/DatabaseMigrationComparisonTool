-- ============================================================================
-- MIGRATION: Enterprise Resource Management Schema, Roles and Privileges
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: DROP EXISTING ROLES/USERS (IF EXISTS) BEFORE RE-CREATING THEM
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS erm_admin;
DROP ROLE IF EXISTS erm_writer;
DROP ROLE IF EXISTS erm_readonly;
DROP ROLE IF EXISTS erm_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE ROLES/USERS WITH SPECIFIED PASSWORD
-- ----------------------------------------------------------------------------
CREATE ROLE erm_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;
CREATE ROLE erm_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;
CREATE ROLE erm_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 10;
CREATE ROLE erm_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB CREATEROLE CONNECTION LIMIT 50;

-- ----------------------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES (IF EXISTS), CHILDREN FIRST, NO CASCADE
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 4: CREATE PARENT TABLES
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL UNIQUE,
    location             VARCHAR(200) NOT NULL DEFAULT 'Unassigned Location',
    annual_budget        NUMERIC(16,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0::NUMERIC),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                 VARCHAR(180) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(14,2) NOT NULL CHECK ((salary > 0::NUMERIC) AND (salary < 10000000::NUMERIC)),
    department_id         BIGINT NULL REFERENCES departments (department_id),
    manager_id            BIGINT NULL REFERENCES employees (employee_id),
    employment_status     VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED', 'RETIRED')),
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE suppliers (
    supplier_id           BIGSERIAL PRIMARY KEY,
    supplier_name          VARCHAR(150) NOT NULL,
    contact_email           VARCHAR(180) NOT NULL,
    phone                    VARCHAR(40) NULL,
    country                  VARCHAR(80) NOT NULL DEFAULT 'Unknown',
    reliability_score        NUMERIC(4,2) NOT NULL DEFAULT 5.00 CHECK ((reliability_score >= 0::NUMERIC) AND (reliability_score <= 10::NUMERIC)),
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE categories (
    category_id            BIGSERIAL PRIMARY KEY,
    category_name            VARCHAR(120) NOT NULL UNIQUE,
    description              TEXT NULL,
    parent_category_id       BIGINT NULL REFERENCES categories (category_id)
);

CREATE TABLE warehouses (
    warehouse_id             BIGSERIAL PRIMARY KEY,
    warehouse_name             VARCHAR(150) NOT NULL,
    address                     VARCHAR(255) NOT NULL,
    capacity                    INTEGER NOT NULL DEFAULT 1000 CHECK (capacity > 0),
    is_operational               BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE customers (
    customer_id               BIGSERIAL PRIMARY KEY,
    first_name                  VARCHAR(80) NOT NULL,
    last_name                   VARCHAR(80) NOT NULL,
    email                        VARCHAR(180) NOT NULL UNIQUE,
    phone                        VARCHAR(40) NULL,
    registration_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points                INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    created_at                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE DEPENDENT TABLES
-- ----------------------------------------------------------------------------
CREATE TABLE products (
    product_id                BIGSERIAL PRIMARY KEY,
    product_name                 VARCHAR(180) NOT NULL,
    category_id                   BIGINT NULL REFERENCES categories (category_id),
    supplier_id                   BIGINT NULL REFERENCES suppliers (supplier_id),
    unit_price                    NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0::NUMERIC),
    units_in_stock                 INTEGER NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    discontinued                    BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE inventory (
    inventory_id                  BIGSERIAL PRIMARY KEY,
    product_id                      BIGINT NOT NULL REFERENCES products (product_id),
    warehouse_id                    BIGINT NOT NULL REFERENCES warehouses (warehouse_id),
    quantity                          INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    last_updated                       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    CONSTRAINT uq_inventory_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id                        BIGSERIAL PRIMARY KEY,
    customer_id                       BIGINT NOT NULL REFERENCES customers (customer_id),
    employee_id                        BIGINT NULL REFERENCES employees (employee_id),
    order_date                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    status                                VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    total_amount                          NUMERIC(16,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0::NUMERIC)
);

CREATE TABLE order_items (
    order_item_id                       BIGSERIAL PRIMARY KEY,
    order_id                              BIGINT NOT NULL REFERENCES orders (order_id),
    product_id                             BIGINT NOT NULL REFERENCES products (product_id),
    quantity                                INTEGER NOT NULL CHECK (quantity > 0),
    unit_price                               NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0::NUMERIC),
    discount_percentage                       NUMERIC(5,2) NOT NULL DEFAULT 0.00 CHECK ((discount_percentage >= 0::NUMERIC) AND (discount_percentage <= 100::NUMERIC))
);

CREATE TABLE audit_log (
    audit_id                                 BIGSERIAL PRIMARY KEY,
    table_name                                 VARCHAR(120) NOT NULL,
    operation                                   VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by                                   VARCHAR(120) NOT NULL DEFAULT CURRENT_USER,
    changed_at                                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    old_data                                       JSONB NULL,
    new_data                                       JSONB NULL
);

-- ----------------------------------------------------------------------------
-- SECTION 6: ADDITIONAL FOREIGN KEY / INDEX ADJUSTMENTS VIA ALTER TABLE
-- ----------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_products_supplier_id ON products (supplier_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_employee_id ON orders (employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_inventory_product_id ON inventory (product_id);
CREATE INDEX idx_inventory_warehouse_id ON inventory (warehouse_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ----------------------------------------------------------------------------
-- SECTION 7: GRANT SCHEMA-LEVEL USAGE PRIVILEGES
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO erm_readonly;
GRANT USAGE ON SCHEMA public TO erm_writer;
GRANT USAGE ON SCHEMA public TO erm_auditor;
GRANT USAGE, CREATE ON SCHEMA public TO erm_admin;

-- ----------------------------------------------------------------------------
-- SECTION 8: GRANT TABLE-LEVEL PRIVILEGES PER ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments, employees, suppliers, categories, warehouses, customers, products, inventory, orders, order_items TO erm_readonly;
GRANT SELECT ON audit_log TO erm_readonly, erm_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, suppliers, categories, warehouses, customers, products, inventory, orders, order_items TO erm_writer;
GRANT SELECT, INSERT ON audit_log TO erm_writer;

GRANT ALL PRIVILEGES ON departments, employees, suppliers, categories, warehouses, customers, products, inventory, orders, order_items, audit_log TO erm_admin;

-- ----------------------------------------------------------------------------
-- SECTION 9: GRANT SEQUENCE PRIVILEGES (REQUIRED FOR SERIAL COLUMNS)
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erm_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erm_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erm_readonly;

-- ----------------------------------------------------------------------------
-- SECTION 10: FINAL CONSISTENCY / SANITY OPERATIONS
-- ----------------------------------------------------------------------------
COMMENT ON TABLE departments IS 'Stores organizational department information including budget allocation.';
COMMENT ON TABLE employees IS 'Stores employee records including hierarchical manager relationships.';
COMMENT ON TABLE suppliers IS 'Stores supplier contact and reliability information.';
COMMENT ON TABLE categories IS 'Stores hierarchical product category information.';
COMMENT ON TABLE warehouses IS 'Stores warehouse facility information and operational capacity.';
COMMENT ON TABLE customers IS 'Stores customer contact and loyalty information.';
COMMENT ON TABLE products IS 'Stores product catalog information linked to categories and suppliers.';
COMMENT ON TABLE inventory IS 'Stores per-warehouse stock levels for each product.';
COMMENT ON TABLE orders IS 'Stores customer order headers including status and totals.';
COMMENT ON TABLE order_items IS 'Stores individual line items associated with each order.';
COMMENT ON TABLE audit_log IS 'Stores generic audit trail entries for INSERT, UPDATE and DELETE operations.';