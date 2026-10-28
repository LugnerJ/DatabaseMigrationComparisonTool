-- ============================================================
-- COMPLEX MIGRATION SCRIPT: E-COMMERCE PLATFORM SCHEMA
-- Creates tables, roles/users, and configures permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT DROPS)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- STEP 2: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE suppliers (
    supplier_id        BIGSERIAL PRIMARY KEY,
    supplier_name       VARCHAR(255) NOT NULL,
    contact_email       VARCHAR(255) NOT NULL UNIQUE,
    contact_phone       VARCHAR(50),
    address_line        VARCHAR(500),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id         BIGSERIAL PRIMARY KEY,
    category_name       VARCHAR(150) NOT NULL,
    category_description TEXT,
    parent_category_id  BIGINT NULL,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id)
        REFERENCES categories (category_id)
);

CREATE TABLE customers (
    customer_id         BIGSERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email_address       VARCHAR(255) NOT NULL UNIQUE,
    phone_number        VARCHAR(50),
    date_of_birth       DATE,
    loyalty_points      INTEGER NOT NULL DEFAULT 0,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id          BIGSERIAL PRIMARY KEY,
    product_name        VARCHAR(255) NOT NULL,
    product_description  TEXT,
    unit_price           NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    sku_code             VARCHAR(100) NOT NULL UNIQUE,
    category_id          BIGINT NOT NULL,
    supplier_id           BIGINT NOT NULL,
    is_discontinued        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES categories (category_id),
    CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers (supplier_id)
);

CREATE TABLE inventory (
    inventory_id          BIGSERIAL PRIMARY KEY,
    product_id             BIGINT NOT NULL,
    quantity_on_hand        INTEGER NOT NULL DEFAULT 0,
    warehouse_location       VARCHAR(255),
    last_restocked_at         TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id)
        REFERENCES products (product_id)
);

CREATE TABLE addresses (
    address_id             BIGSERIAL PRIMARY KEY,
    customer_id             BIGINT NOT NULL,
    address_line_1            VARCHAR(255) NOT NULL,
    address_line_2            VARCHAR(255),
    city_name                 VARCHAR(150) NOT NULL,
    state_province             VARCHAR(150),
    postal_code                 VARCHAR(50),
    country_name                 VARCHAR(150) NOT NULL,
    is_default_address            BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_addresses_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
);

CREATE TABLE orders (
    order_id                BIGSERIAL PRIMARY KEY,
    customer_id               BIGINT NOT NULL,
    order_date                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                  VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address_id               BIGINT NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_address FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
);

CREATE TABLE order_items (
    order_item_id             BIGSERIAL PRIMARY KEY,
    order_id                    BIGINT NOT NULL,
    product_id                    BIGINT NOT NULL,
    quantity_ordered                 INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order                NUMERIC(12,2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES products (product_id)
);

CREATE TABLE payments (
    payment_id                 BIGSERIAL PRIMARY KEY,
    order_id                      BIGINT NOT NULL,
    payment_date                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_amount                    NUMERIC(14,2) NOT NULL,
    payment_method                       VARCHAR(50) NOT NULL,
    payment_status                          VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
);

CREATE TABLE reviews (
    review_id                     BIGSERIAL PRIMARY KEY,
    product_id                       BIGINT NOT NULL,
    customer_id                        BIGINT NOT NULL,
    review_rating                         INTEGER NOT NULL,
    review_comment                            TEXT,
    review_date                                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
);

-- ------------------------------------------------------------
-- STEP 3: CREATE INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------

CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_products_supplier_id ON products (supplier_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_payments_order_id ON payments (order_id);
CREATE INDEX idx_reviews_product_id ON reviews (product_id);
CREATE INDEX idx_addresses_customer_id ON addresses (customer_id);

-- ------------------------------------------------------------
-- STEP 4: ADDITIONAL TABLE STRUCTURE CHANGES VIA ALTER TABLE
-- (Standalone auto-commit statements, not on views)
-- ------------------------------------------------------------

ALTER TABLE customers ADD COLUMN account_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE';
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(10,3);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;

-- ------------------------------------------------------------
-- STEP 5: DROP AND RECREATE ROLES / USERS (IDEMPOTENT)
-- ------------------------------------------------------------

DROP ROLE IF EXISTS shop_admin_role;
DROP ROLE IF EXISTS shop_readonly_role;
DROP ROLE IF EXISTS shop_readwrite_role;

CREATE ROLE shop_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE shop_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 6: ASSIGN OWNERSHIP OF TABLES TO ADMIN ROLE
-- ------------------------------------------------------------

ALTER TABLE suppliers OWNER TO shop_admin_role;
ALTER TABLE categories OWNER TO shop_admin_role;
ALTER TABLE customers OWNER TO shop_admin_role;
ALTER TABLE products OWNER TO shop_admin_role;
ALTER TABLE inventory OWNER TO shop_admin_role;
ALTER TABLE addresses OWNER TO shop_admin_role;
ALTER TABLE orders OWNER TO shop_admin_role;
ALTER TABLE order_items OWNER TO shop_admin_role;
ALTER TABLE payments OWNER TO shop_admin_role;
ALTER TABLE reviews OWNER TO shop_admin_role;

-- ------------------------------------------------------------
-- STEP 7: GRANT PERMISSIONS TO READONLY ROLE
-- ------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO shop_readonly_role;
GRANT USAGE ON SCHEMA public TO shop_readonly_role;
GRANT SELECT ON suppliers TO shop_readonly_role;
GRANT SELECT ON categories TO shop_readonly_role;
GRANT SELECT ON customers TO shop_readonly_role;
GRANT SELECT ON products TO shop_readonly_role;
GRANT SELECT ON inventory TO shop_readonly_role;
GRANT SELECT ON addresses TO shop_readonly_role;
GRANT SELECT ON orders TO shop_readonly_role;
GRANT SELECT ON order_items TO shop_readonly_role;
GRANT SELECT ON payments TO shop_readonly_role;
GRANT SELECT ON reviews TO shop_readonly_role;

-- ------------------------------------------------------------
-- STEP 8: GRANT PERMISSIONS TO READ-WRITE ROLE
-- ------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO shop_readwrite_role;
GRANT USAGE ON SCHEMA public TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO shop_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON reviews TO shop_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_readwrite_role;

-- ------------------------------------------------------------
-- STEP 9: REVOKE UNNECESSARY DEFAULT PUBLIC PRIVILEGES
-- ------------------------------------------------------------

REVOKE ALL ON suppliers FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON inventory FROM PUBLIC;
REVOKE ALL ON addresses FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON payments FROM PUBLIC;
REVOKE ALL ON reviews FROM PUBLIC;