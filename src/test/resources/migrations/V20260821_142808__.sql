-- ============================================================
-- Complex Migration Script: Company Management System
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- 1. DATABASE CREATION
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS acme_corp_db;
CREATE DATABASE acme_corp_db;

-- ------------------------------------------------------------
-- 2. ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_editor;
CREATE ROLE app_editor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_viewer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting;
CREATE ROLE app_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. TABLE: departments
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(120) NOT NULL,
    department_budget  NUMERIC(14,2) NOT NULL DEFAULT 0,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 4. TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id            INTEGER,
    employment_status    VARCHAR(30) NOT NULL DEFAULT 'active',
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

-- ------------------------------------------------------------
-- 5. TABLE: customers
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    company_name          VARCHAR(150) NOT NULL,
    contact_name           VARCHAR(120),
    contact_email          VARCHAR(150) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    registration_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points           INTEGER NOT NULL DEFAULT 0,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 6. TABLE: products
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name           VARCHAR(150) NOT NULL,
    sku                     VARCHAR(60) NOT NULL UNIQUE,
    unit_price               NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity            INTEGER NOT NULL DEFAULT 0,
    category                  VARCHAR(80),
    is_discontinued            BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- 7. TABLE: orders
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id             INTEGER NOT NULL,
    employee_id             INTEGER,
    order_date               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    shipped_date              TIMESTAMP WITHOUT TIME ZONE,
    order_status               VARCHAR(30) NOT NULL DEFAULT 'pending',
    total_amount                NUMERIC(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_order_employee
        FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
);

-- ------------------------------------------------------------
-- 8. TABLE: order_items
-- ------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id           SERIAL PRIMARY KEY,
    order_id                  INTEGER NOT NULL,
    product_id                 INTEGER NOT NULL,
    quantity                     INTEGER NOT NULL DEFAULT 1,
    unit_price                    NUMERIC(10,2) NOT NULL DEFAULT 0,
    discount                        NUMERIC(5,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_orderitem_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_orderitem_product
        FOREIGN KEY (product_id) REFERENCES products (product_id)
);

-- ------------------------------------------------------------
-- 9. ADDITIONAL STRUCTURAL CHANGES (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD COLUMN office_location VARCHAR(100);

ALTER TABLE customers
    ADD COLUMN preferred_language VARCHAR(40) DEFAULT 'en';

ALTER TABLE products
    ADD COLUMN supplier_name VARCHAR(150);

ALTER TABLE orders
    ADD COLUMN notes TEXT;

ALTER TABLE order_items
    ADD COLUMN line_notes VARCHAR(255);

-- ------------------------------------------------------------
-- 10. INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department;
CREATE INDEX idx_employees_department ON employees (department_id);

DROP INDEX IF EXISTS idx_orders_customer;
CREATE INDEX idx_orders_customer ON orders (customer_id);

DROP INDEX IF EXISTS idx_orderitems_order;
CREATE INDEX idx_orderitems_order ON order_items (order_id);

DROP INDEX IF EXISTS idx_products_category;
CREATE INDEX idx_products_category ON products (category);

-- ------------------------------------------------------------
-- 11. PERMISSIONS AND GRANTS
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE acme_corp_db TO app_admin, app_editor, app_viewer, app_reporting;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_editor;

GRANT SELECT ON TABLE departments TO app_viewer;
GRANT SELECT ON TABLE employees TO app_viewer;
GRANT SELECT ON TABLE customers TO app_viewer;
GRANT SELECT ON TABLE products TO app_viewer;
GRANT SELECT ON TABLE orders TO app_viewer;
GRANT SELECT ON TABLE order_items TO app_viewer;

GRANT SELECT ON TABLE orders TO app_reporting;
GRANT SELECT ON TABLE order_items TO app_reporting;
GRANT SELECT ON TABLE customers TO app_reporting;
GRANT SELECT ON TABLE products TO app_reporting;

REVOKE INSERT, UPDATE, DELETE ON TABLE departments FROM app_viewer;
REVOKE INSERT, UPDATE, DELETE ON TABLE employees FROM app_viewer;

-- ------------------------------------------------------------
-- 12. SEQUENCE PRIVILEGES
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_editor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

-- ------------------------------------------------------------
-- 13. SAMPLE SEED DATA
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_budget)
VALUES
    ('Engineering', 500000.00),
    ('Sales', 250000.00),
    ('Human Resources', 120000.00),
    ('Marketing', 180000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@acme.example', 95000.00, 1, 'active'),
    ('Brian', 'Smith', 'brian.smith@acme.example', 72000.00, 2, 'active'),
    ('Carla', 'Diaz', 'carla.diaz@acme.example', 68000.00, 3, 'active'),
    ('David', 'Wong', 'david.wong@acme.example', 88000.00, 1, 'active');

INSERT INTO customers (company_name, contact_name, contact_email, phone_number)
VALUES
    ('Northwind Traders', 'Ellen Frost', 'ellen.frost@northwind.example', '555-0101'),
    ('Globex Corporation', 'Frank Miller', 'frank.miller@globex.example', '555-0202');

INSERT INTO products (product_name, sku, unit_price, stock_quantity, category)
VALUES
    ('Wireless Mouse', 'SKU-1001', 25.99, 150, 'Electronics'),
    ('Mechanical Keyboard', 'SKU-1002', 79.99, 80, 'Electronics'),
    ('Office Chair', 'SKU-2001', 149.99, 40, 'Furniture');

INSERT INTO orders (customer_id, employee_id, order_status, total_amount)
VALUES
    (1, 1, 'completed', 105.98),
    (2, 2, 'pending', 149.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 2, 25.99),
    (1, 2, 1, 79.99),
    (2, 3, 1, 149.99);

-- ------------------------------------------------------------
-- 14. FINAL COMMIT
-- ------------------------------------------------------------
COMMIT;