-- =====================================================================
-- MIGRATION: E-Commerce Platform Schema, Roles and Permissions
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 1: ROLES / USERS
-- ---------------------------------------------------------------------

DROP ROLE IF EXISTS ecommerce_admin;
CREATE ROLE ecommerce_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

DROP ROLE IF EXISTS ecommerce_app;
CREATE ROLE ecommerce_app WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS ecommerce_readonly;
CREATE ROLE ecommerce_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS ecommerce_reporting;
CREATE ROLE ecommerce_reporting WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN SAFE ORDER, CASCADE FOR SAFETY)
-- ---------------------------------------------------------------------

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- ---------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ---------------------------------------------------------------------

CREATE TABLE categories (
    category_id            SERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL,
    category_description   TEXT,
    parent_category_id     INTEGER,
    is_active              BOOLEAN NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id            SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email_address          VARCHAR(255) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    date_of_birth           DATE,
    registration_date       TIMESTAMP NOT NULL DEFAULT NOW(),
    is_email_verified       BOOLEAN NOT NULL DEFAULT FALSE,
    loyalty_points           INTEGER NOT NULL DEFAULT 0,
    account_status           VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at               TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE addresses (
    address_id              SERIAL PRIMARY KEY,
    customer_id             INTEGER NOT NULL,
    address_line_1          VARCHAR(255) NOT NULL,
    address_line_2          VARCHAR(255),
    city_name               VARCHAR(100) NOT NULL,
    state_province          VARCHAR(100),
    postal_code             VARCHAR(20) NOT NULL,
    country_name            VARCHAR(100) NOT NULL,
    is_default_shipping     BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id              SERIAL PRIMARY KEY,
    category_id              INTEGER,
    product_sku               VARCHAR(64) NOT NULL UNIQUE,
    product_name               VARCHAR(255) NOT NULL,
    product_description         TEXT,
    unit_price                   NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity                INTEGER NOT NULL DEFAULT 0,
    weight_in_kg                   NUMERIC(8,3),
    is_discontinued                 BOOLEAN NOT NULL DEFAULT FALSE,
    manufacturer_name               VARCHAR(150),
    created_at                       TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                       TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id                 SERIAL PRIMARY KEY,
    customer_id              INTEGER NOT NULL,
    shipping_address_id       INTEGER,
    billing_address_id         INTEGER,
    order_status                 VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_total_amount            NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code                   VARCHAR(10) NOT NULL DEFAULT 'USD',
    order_placed_at                   TIMESTAMP NOT NULL DEFAULT NOW(),
    order_shipped_at                   TIMESTAMP,
    order_delivered_at                   TIMESTAMP,
    notes                                 TEXT
);

CREATE TABLE order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_id                 INTEGER NOT NULL,
    product_id               INTEGER NOT NULL,
    quantity_ordered           INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase       NUMERIC(12,2) NOT NULL,
    discount_amount               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total_amount               NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE payments (
    payment_id               SERIAL PRIMARY KEY,
    order_id                 INTEGER NOT NULL,
    payment_method             VARCHAR(50) NOT NULL,
    payment_status               VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    payment_amount                 NUMERIC(14,2) NOT NULL,
    transaction_reference           VARCHAR(128),
    paid_at                           TIMESTAMP,
    created_at                         TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE reviews (
    review_id                SERIAL PRIMARY KEY,
    product_id                INTEGER NOT NULL,
    customer_id                INTEGER NOT NULL,
    rating_value                  INTEGER NOT NULL,
    review_title                    VARCHAR(255),
    review_body                       TEXT,
    is_verified_purchase                BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (VIA ALTER TABLE ON NEW TABLES)
-- ---------------------------------------------------------------------

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent_category
    FOREIGN KEY (parent_category_id)
    REFERENCES categories (category_id);

ALTER TABLE addresses
    ADD CONSTRAINT fk_addresses_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON DELETE CASCADE;

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id)
    REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON DELETE CASCADE;

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_shipping_address
    FOREIGN KEY (shipping_address_id)
    REFERENCES addresses (address_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_billing_address
    FOREIGN KEY (billing_address_id)
    REFERENCES addresses (address_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
    ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id)
    REFERENCES products (product_id);

ALTER TABLE payments
    ADD CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders (order_id)
    ON DELETE CASCADE;

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_product
    FOREIGN KEY (product_id)
    REFERENCES products (product_id)
    ON DELETE CASCADE;

ALTER TABLE reviews
    ADD CONSTRAINT fk_reviews_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON DELETE CASCADE;

-- ---------------------------------------------------------------------
-- SECTION 5: INDEXES
-- ---------------------------------------------------------------------

CREATE INDEX idx_customers_email ON customers (email_address);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_payments_order ON payments (order_id);
CREATE INDEX idx_reviews_product ON reviews (product_id);
CREATE INDEX idx_addresses_customer ON addresses (customer_id);

-- ---------------------------------------------------------------------
-- SECTION 6: SCHEMA-LEVEL AND TABLE-LEVEL PERMISSIONS
-- ---------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO ecommerce_admin, ecommerce_app, ecommerce_readonly, ecommerce_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ecommerce_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ecommerce_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    categories,
    customers,
    addresses,
    products,
    orders,
    order_items,
    payments,
    reviews
TO ecommerce_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO ecommerce_app;

GRANT SELECT ON
    categories,
    customers,
    addresses,
    products,
    orders,
    order_items,
    payments,
    reviews
TO ecommerce_readonly;

GRANT SELECT ON
    products,
    categories,
    orders,
    order_items,
    payments
TO ecommerce_reporting;

REVOKE ALL PRIVILEGES ON customers, addresses, payments FROM ecommerce_reporting;

GRANT CONNECT ON DATABASE postgres TO ecommerce_app, ecommerce_readonly, ecommerce_reporting;