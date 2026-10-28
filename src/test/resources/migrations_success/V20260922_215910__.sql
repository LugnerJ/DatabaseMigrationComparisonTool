-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, multiple related tables, and configures permissions
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ---------------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILDREN BEFORE PARENTS, NO CASCADE)
-- ---------------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- SECTION 3: CREATE PARENT TABLES
-- ---------------------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    budget              NUMERIC(14,2) DEFAULT 0,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id         SERIAL PRIMARY KEY,
    category_name       VARCHAR(100) NOT NULL,
    parent_category_id  INTEGER,
    description         TEXT,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id         SERIAL PRIMARY KEY,
    supplier_name       VARCHAR(150) NOT NULL,
    contact_email       VARCHAR(150),
    contact_phone       VARCHAR(30),
    address             TEXT,
    country             VARCHAR(80),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(80) NOT NULL,
    last_name           VARCHAR(80) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id       INTEGER REFERENCES departments(department_id),
    manager_id          INTEGER REFERENCES employees(employee_id),
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id         SERIAL PRIMARY KEY,
    full_name           VARCHAR(150) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    phone               VARCHAR(30),
    registration_date   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points      INTEGER NOT NULL DEFAULT 0,
    is_vip              BOOLEAN NOT NULL DEFAULT FALSE
);

-- ---------------------------------------------------------------------
-- SECTION 4: CREATE DEPENDENT TABLES
-- ---------------------------------------------------------------------

CREATE TABLE products (
    product_id          SERIAL PRIMARY KEY,
    product_name        VARCHAR(200) NOT NULL,
    category_id         INTEGER REFERENCES categories(category_id),
    supplier_id         INTEGER REFERENCES suppliers(supplier_id),
    unit_price          NUMERIC(10,2) NOT NULL DEFAULT 0,
    currency_code       CHAR(3) NOT NULL DEFAULT 'USD',
    is_discontinued     BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id        SERIAL PRIMARY KEY,
    product_id          INTEGER REFERENCES products(product_id),
    warehouse_location  VARCHAR(100) NOT NULL,
    quantity_on_hand    INTEGER NOT NULL DEFAULT 0,
    reorder_level        INTEGER NOT NULL DEFAULT 10,
    last_restock_date   TIMESTAMP
);

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id          INTEGER REFERENCES customers(customer_id),
    employee_id          INTEGER REFERENCES employees(employee_id),
    order_date           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status         VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address     TEXT,
    total_amount         NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER REFERENCES orders(order_id),
    product_id           INTEGER REFERENCES products(product_id),
    quantity             INTEGER NOT NULL DEFAULT 1,
    unit_price           NUMERIC(10,2) NOT NULL DEFAULT 0,
    discount_percent     NUMERIC(5,2) NOT NULL DEFAULT 0
);

CREATE TABLE audit_log (
    audit_id             SERIAL PRIMARY KEY,
    employee_id          INTEGER REFERENCES employees(employee_id),
    action_type          VARCHAR(50) NOT NULL,
    table_affected       VARCHAR(100) NOT NULL,
    action_timestamp     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details              TEXT
);

-- ---------------------------------------------------------------------
-- SECTION 5: TABLE OWNERSHIP (ALTER TABLE, NOT A VIEW, NO CHECK CONSTRAINTS)
-- ---------------------------------------------------------------------

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE categories OWNER TO app_admin;
ALTER TABLE suppliers OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE customers OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE inventory OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE order_items OWNER TO app_admin;
ALTER TABLE audit_log OWNER TO app_admin;

-- ---------------------------------------------------------------------
-- SECTION 6: SCHEMA-LEVEL PRIVILEGES
-- ---------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ---------------------------------------------------------------------
-- SECTION 7: TABLE-LEVEL PRIVILEGES
-- ---------------------------------------------------------------------

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON suppliers TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON inventory TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON orders TO app_auditor;

-- ---------------------------------------------------------------------
-- SECTION 8: SEQUENCE PRIVILEGES (REQUIRED FOR SERIAL INSERTS)
-- ---------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

-- ---------------------------------------------------------------------
-- SECTION 9: REVOKE UNWANTED PUBLIC ACCESS
-- ---------------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON suppliers FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON inventory FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;