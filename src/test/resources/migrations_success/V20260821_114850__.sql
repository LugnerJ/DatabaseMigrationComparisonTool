CREATE DATABASE ecommerce_platform;

BEGIN;

DROP ROLE IF EXISTS ecom_admin;
CREATE ROLE ecom_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS ecom_app_user;
CREATE ROLE ecom_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS ecom_readonly;
CREATE ROLE ecom_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS ecom_auditor;
CREATE ROLE ecom_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

BEGIN;

DROP SCHEMA IF EXISTS retail CASCADE;
CREATE SCHEMA retail;

DROP TABLE IF EXISTS retail.audit_log;
DROP TABLE IF EXISTS retail.order_items;
DROP TABLE IF EXISTS retail.orders;
DROP TABLE IF EXISTS retail.products;
DROP TABLE IF EXISTS retail.employees;
DROP TABLE IF EXISTS retail.customers;
DROP TABLE IF EXISTS retail.categories;

CREATE TABLE retail.categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE retail.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE retail.employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department VARCHAR(50) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    manager_id INTEGER REFERENCES retail.employees(employee_id)
);

CREATE TABLE retail.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES retail.categories(category_id),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE retail.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES retail.customers(customer_id),
    employee_id INTEGER REFERENCES retail.employees(employee_id),
    order_date TIMESTAMP NOT NULL DEFAULT now(),
    order_status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
        CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);

CREATE TABLE retail.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES retail.orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES retail.products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE retail.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMP NOT NULL DEFAULT now(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

BEGIN;

DROP INDEX IF EXISTS retail.idx_products_category_id;
CREATE INDEX idx_products_category_id ON retail.products(category_id);

DROP INDEX IF EXISTS retail.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON retail.orders(customer_id);

DROP INDEX IF EXISTS retail.idx_orders_employee_id;
CREATE INDEX idx_orders_employee_id ON retail.orders(employee_id);

DROP INDEX IF EXISTS retail.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON retail.order_items(order_id);

DROP INDEX IF EXISTS retail.idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON retail.order_items(product_id);

DROP INDEX IF EXISTS retail.idx_customers_email;
CREATE INDEX idx_customers_email ON retail.customers(email);

DROP INDEX IF EXISTS retail.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON retail.employees(manager_id);

DROP INDEX IF EXISTS retail.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON retail.audit_log(table_name);

COMMIT;

BEGIN;

GRANT CONNECT ON DATABASE ecommerce_platform TO ecom_admin, ecom_app_user, ecom_readonly, ecom_auditor;

GRANT USAGE ON SCHEMA retail TO ecom_admin, ecom_app_user, ecom_readonly, ecom_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA retail TO ecom_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA retail TO ecom_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON retail.categories TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail.customers TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail.employees TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail.products TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail.orders TO ecom_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail.order_items TO ecom_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA retail TO ecom_app_user;

GRANT SELECT ON retail.categories TO ecom_readonly;
GRANT SELECT ON retail.customers TO ecom_readonly;
GRANT SELECT ON retail.employees TO ecom_readonly;
GRANT SELECT ON retail.products TO ecom_readonly;
GRANT SELECT ON retail.orders TO ecom_readonly;
GRANT SELECT ON retail.order_items TO ecom_readonly;

GRANT SELECT ON retail.audit_log TO ecom_auditor;
GRANT INSERT ON retail.audit_log TO ecom_app_user;

REVOKE ALL ON retail.audit_log FROM ecom_readonly;
REVOKE ALL ON retail.employees FROM ecom_readonly;

COMMIT;