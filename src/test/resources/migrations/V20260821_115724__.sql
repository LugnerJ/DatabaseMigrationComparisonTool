-- ============================================================
-- COMPLEX MIGRATION SCRIPT: SCHEMA, TABLES, ROLES, PERMISSIONS
-- ============================================================

-- Create a dedicated reporting database (dropped first if it exists)
DROP DATABASE IF EXISTS reporting_db;
CREATE DATABASE reporting_db;

-- ============================================================
-- CLEANUP EXISTING TABLES (children before parents, no CASCADE)
-- ============================================================
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS suppliers;

-- ============================================================
-- TABLE CREATION
-- ============================================================
CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code CHAR(5) NOT NULL,
    created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active        BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name        VARCHAR(60) NOT NULL,
    last_name         VARCHAR(60) NOT NULL,
    email             VARCHAR(150) NOT NULL,
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    salary            NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id     INTEGER,
    manager_id         INTEGER,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
    assignment_id    SERIAL PRIMARY KEY,
    employee_id      INTEGER NOT NULL,
    project_name     VARCHAR(150) NOT NULL,
    assigned_on      DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated  NUMERIC(6,2) DEFAULT 0,
    notes            TEXT
);

CREATE TABLE suppliers (
    supplier_id    SERIAL PRIMARY KEY,
    supplier_name  VARCHAR(150) NOT NULL,
    contact_email  VARCHAR(150),
    contact_phone  VARCHAR(30),
    country        VARCHAR(80),
    created_at     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id        SERIAL PRIMARY KEY,
    full_name          VARCHAR(150) NOT NULL,
    email              VARCHAR(150) NOT NULL,
    phone_number       VARCHAR(30),
    registration_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points     INTEGER DEFAULT 0,
    is_vip             BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id      SERIAL PRIMARY KEY,
    product_name    VARCHAR(200) NOT NULL,
    sku             VARCHAR(50) NOT NULL,
    unit_price      NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity  INTEGER NOT NULL DEFAULT 0,
    supplier_id     INTEGER,
    category        VARCHAR(100),
    description     TEXT,
    created_at      TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_reviews (
    review_id     SERIAL PRIMARY KEY,
    product_id    INTEGER NOT NULL,
    customer_id   INTEGER NOT NULL,
    rating        SMALLINT NOT NULL,
    review_text   TEXT,
    review_date   TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id          SERIAL PRIMARY KEY,
    customer_id       INTEGER NOT NULL,
    employee_id       INTEGER,
    order_date        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status      VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount      NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address  VARCHAR(250)
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL,
    product_id           INTEGER NOT NULL,
    quantity             INTEGER NOT NULL DEFAULT 1,
    unit_price           NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    discount_percentage  NUMERIC(5,2) DEFAULT 0.00
);

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (standalone autocommit ALTER TABLE)
-- ============================================================
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE employee_assignments ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE products ADD CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);
ALTER TABLE product_reviews ADD CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE product_reviews ADD CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id);

-- ============================================================
-- ROLES AND USERS
-- ============================================================
DROP ROLE IF EXISTS app_read_only;
DROP ROLE IF EXISTS app_read_write;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS sales_analyst;

CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- PERMISSIONS
-- ============================================================
REVOKE ALL PRIVILEGES ON DATABASE reporting_db FROM PUBLIC;

GRANT CONNECT ON DATABASE reporting_db TO app_read_only, app_read_write, app_admin, hr_manager, sales_analyst;

GRANT SELECT ON departments, employees, employee_assignments, suppliers, customers, products, product_reviews, orders, order_items TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, employee_assignments, suppliers, customers, products, product_reviews, orders, order_items TO app_read_write;

GRANT ALL PRIVILEGES ON departments, employees, employee_assignments, suppliers, customers, products, product_reviews, orders, order_items TO app_admin;

GRANT SELECT, INSERT, UPDATE ON employees, employee_assignments, departments TO hr_manager;

GRANT SELECT ON customers, orders, order_items, products, product_reviews TO sales_analyst;

GRANT INSERT, UPDATE ON orders, order_items TO sales_analyst;

REVOKE DELETE ON employees FROM hr_manager;

REVOKE INSERT, UPDATE, DELETE ON suppliers FROM sales_analyst;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write, app_admin, hr_manager, sales_analyst;

GRANT USAGE ON SCHEMA public TO app_read_only, app_read_write, app_admin, hr_manager, sales_analyst;