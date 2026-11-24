-- ============================================================
-- COMPLEX MIGRATION: E-COMMERCE PLATFORM SCHEMA
-- Creates tables, roles/users and configures permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (children first to respect FKs)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

-- ------------------------------------------------------------
-- STEP 2: DROP EXISTING ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS ecommerce_admin;
DROP ROLE IF EXISTS ecommerce_app;
DROP ROLE IF EXISTS ecommerce_readonly;
DROP ROLE IF EXISTS ecommerce_reports;

-- ------------------------------------------------------------
-- STEP 3: CREATE CORE LOOKUP TABLES
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id     BIGINT PRIMARY KEY,
    category_name   VARCHAR(150) NOT NULL,
    description     TEXT,
    is_active       BOOLEAN DEFAULT TRUE,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id     BIGINT PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    phone_number    VARCHAR(30),
    date_of_birth   DATE,
    loyalty_points  INTEGER DEFAULT 0,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE warehouses (
    warehouse_id    BIGINT PRIMARY KEY,
    warehouse_name  VARCHAR(150) NOT NULL,
    location        VARCHAR(255),
    capacity        INTEGER,
    manager_name    VARCHAR(150),
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 4: CREATE PRODUCT-RELATED TABLES
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id      BIGINT PRIMARY KEY,
    category_id      BIGINT NOT NULL REFERENCES categories (category_id),
    sku              VARCHAR(64) NOT NULL UNIQUE,
    product_name     VARCHAR(255) NOT NULL,
    description      TEXT,
    price            NUMERIC(12, 2) NOT NULL,
    stock_quantity   INTEGER DEFAULT 0,
    weight_kg        NUMERIC(8, 3),
    is_discontinued  BOOLEAN DEFAULT FALSE,
    created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 5: CREATE ADDRESS & EMPLOYEE TABLES
-- ------------------------------------------------------------
CREATE TABLE addresses (
    address_id      BIGINT PRIMARY KEY,
    customer_id     BIGINT NOT NULL REFERENCES customers (customer_id),
    address_line1   VARCHAR(255) NOT NULL,
    address_line2   VARCHAR(255),
    city            VARCHAR(120) NOT NULL,
    state_province  VARCHAR(120),
    postal_code     VARCHAR(30),
    country         VARCHAR(120) NOT NULL,
    is_default      BOOLEAN DEFAULT FALSE,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id     BIGINT PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL,
    salary          NUMERIC(12, 2),
    department      VARCHAR(120),
    manager_id      BIGINT REFERENCES employees (employee_id),
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 6: CREATE ORDER-RELATED TABLES
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id            BIGINT PRIMARY KEY,
    customer_id         BIGINT NOT NULL REFERENCES customers (customer_id),
    shipping_address_id BIGINT NOT NULL REFERENCES addresses (address_id),
    order_date          TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    order_status        VARCHAR(50) DEFAULT 'PENDING',
    total_amount        NUMERIC(14, 2) DEFAULT 0,
    payment_method      VARCHAR(80),
    created_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE order_items (
    order_item_id   BIGINT PRIMARY KEY,
    order_id        BIGINT NOT NULL REFERENCES orders (order_id),
    product_id      BIGINT NOT NULL REFERENCES products (product_id),
    quantity        INTEGER NOT NULL,
    unit_price      NUMERIC(12, 2) NOT NULL,
    subtotal        NUMERIC(14, 2) NOT NULL,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 7: CREATE INVENTORY & REVIEW TABLES
-- ------------------------------------------------------------
CREATE TABLE inventory (
    inventory_id    BIGINT PRIMARY KEY,
    product_id      BIGINT NOT NULL REFERENCES products (product_id),
    warehouse_id    BIGINT NOT NULL REFERENCES warehouses (warehouse_id),
    quantity        INTEGER DEFAULT 0,
    last_restocked  TIMESTAMP WITHOUT TIME ZONE,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE reviews (
    review_id       BIGINT PRIMARY KEY,
    product_id      BIGINT NOT NULL REFERENCES products (product_id),
    customer_id     BIGINT NOT NULL REFERENCES customers (customer_id),
    rating          SMALLINT NOT NULL,
    review_comment  TEXT,
    review_date     TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 8: CREATE AUDIT LOG TABLE
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id          BIGINT PRIMARY KEY,
    table_name      VARCHAR(120) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL,
    changed_by      VARCHAR(120),
    changed_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    old_data        JSONB,
    new_data        JSONB
);

-- ------------------------------------------------------------
-- STEP 9: CREATE ROLES / USERS WITH LOGIN CAPABILITY
-- ------------------------------------------------------------
CREATE ROLE ecommerce_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE ecommerce_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_reports WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 10: SCHEMA LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO ecommerce_admin;
GRANT USAGE ON SCHEMA public TO ecommerce_app;
GRANT USAGE ON SCHEMA public TO ecommerce_readonly;
GRANT USAGE ON SCHEMA public TO ecommerce_reports;

-- ------------------------------------------------------------
-- STEP 11: ADMIN ROLE - FULL PRIVILEGES ON EVERYTHING
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE categories TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE warehouses TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE products TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE addresses TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE reviews TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO ecommerce_admin;

-- ------------------------------------------------------------
-- STEP 12: APPLICATION ROLE - READ/WRITE ON TRANSACTIONAL TABLES
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO ecommerce_app;
GRANT SELECT ON TABLE categories TO ecommerce_app;
GRANT SELECT ON TABLE warehouses TO ecommerce_app;
GRANT SELECT, INSERT ON TABLE audit_log TO ecommerce_app;

-- ------------------------------------------------------------
-- STEP 13: READONLY ROLE - SELECT ONLY ON ALL TABLES
-- ------------------------------------------------------------
GRANT SELECT ON TABLE categories TO ecommerce_readonly;
GRANT SELECT ON TABLE customers TO ecommerce_readonly;
GRANT SELECT ON TABLE warehouses TO ecommerce_readonly;
GRANT SELECT ON TABLE products TO ecommerce_readonly;
GRANT SELECT ON TABLE addresses TO ecommerce_readonly;
GRANT SELECT ON TABLE employees TO ecommerce_readonly;
GRANT SELECT ON TABLE orders TO ecommerce_readonly;
GRANT SELECT ON TABLE order_items TO ecommerce_readonly;
GRANT SELECT ON TABLE inventory TO ecommerce_readonly;
GRANT SELECT ON TABLE reviews TO ecommerce_readonly;
GRANT SELECT ON TABLE audit_log TO ecommerce_readonly;

-- ------------------------------------------------------------
-- STEP 14: REPORTS ROLE - SELECT ON SPECIFIC REPORTING TABLES
-- ------------------------------------------------------------
GRANT SELECT ON TABLE orders TO ecommerce_reports;
GRANT SELECT ON TABLE order_items TO ecommerce_reports;
GRANT SELECT ON TABLE products TO ecommerce_reports;
GRANT SELECT ON TABLE customers TO ecommerce_reports;
GRANT SELECT ON TABLE categories TO ecommerce_reports;
GRANT SELECT ON TABLE inventory TO ecommerce_reports;

-- ------------------------------------------------------------
-- STEP 15: PERFORMANCE INDEXES FOR COMMON QUERIES
-- ------------------------------------------------------------
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_addresses_customer_id ON addresses (customer_id);
CREATE INDEX idx_inventory_product_id ON inventory (product_id);
CREATE INDEX idx_inventory_warehouse_id ON inventory (warehouse_id);
CREATE INDEX idx_reviews_product_id ON reviews (product_id);
CREATE INDEX idx_reviews_customer_id ON reviews (customer_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);