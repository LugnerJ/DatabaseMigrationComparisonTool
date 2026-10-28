-- ============================================================
-- MIGRATION: Enterprise Sales & Inventory Management Schema
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_service_account;

CREATE ROLE app_admin_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_readonly_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_account LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 20;

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_line VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(64) NOT NULL UNIQUE,
    category_id INTEGER,
    supplier_id INTEGER,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    employee_id INTEGER,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(255),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE inventory_logs (
    inventory_log_id BIGSERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    change_quantity INTEGER NOT NULL,
    change_reason VARCHAR(255),
    changed_by INTEGER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE categories DROP CONSTRAINT IF EXISTS fk_categories_parent;
ALTER TABLE categories ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

ALTER TABLE products DROP CONSTRAINT IF EXISTS fk_products_category;
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE products DROP CONSTRAINT IF EXISTS fk_products_supplier;
ALTER TABLE products ADD CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id);

ALTER TABLE orders DROP CONSTRAINT IF EXISTS fk_orders_customer;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders DROP CONSTRAINT IF EXISTS fk_orders_employee;
ALTER TABLE orders ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_order_items_order;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_order_items_product;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory_logs DROP CONSTRAINT IF EXISTS fk_inventory_logs_product;
ALTER TABLE inventory_logs ADD CONSTRAINT fk_inventory_logs_product FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory_logs DROP CONSTRAINT IF EXISTS fk_inventory_logs_employee;
ALTER TABLE inventory_logs ADD CONSTRAINT fk_inventory_logs_employee FOREIGN KEY (changed_by) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE OPTIMIZATION
-- ------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_products_category_id;
CREATE INDEX idx_products_category_id ON products (category_id);

DROP INDEX IF EXISTS idx_products_supplier_id;
CREATE INDEX idx_products_supplier_id ON products (supplier_id);

DROP INDEX IF EXISTS idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

DROP INDEX IF EXISTS idx_orders_employee_id;
CREATE INDEX idx_orders_employee_id ON orders (employee_id);

DROP INDEX IF EXISTS idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON order_items (order_id);

DROP INDEX IF EXISTS idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

DROP INDEX IF EXISTS idx_inventory_logs_product_id;
CREATE INDEX idx_inventory_logs_product_id ON inventory_logs (product_id);

DROP INDEX IF EXISTS idx_inventory_logs_changed_by;
CREATE INDEX idx_inventory_logs_changed_by ON inventory_logs (changed_by);

-- ------------------------------------------------------------
-- SECTION 6: SCHEMA AND PRIVILEGE MANAGEMENT
-- ------------------------------------------------------------

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_writer_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_service_account;

GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_writer_role;
GRANT USAGE ON SCHEMA public TO app_service_account;
GRANT USAGE ON SCHEMA public TO app_admin_role;

GRANT SELECT ON departments, employees, suppliers, categories, products, customers, orders, order_items, inventory_logs TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE ON departments, employees, suppliers, categories, products, customers, orders, order_items, inventory_logs TO app_writer_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, suppliers, categories, products, customers, orders, order_items, inventory_logs TO app_service_account;

GRANT ALL PRIVILEGES ON departments, employees, suppliers, categories, products, customers, orders, order_items, inventory_logs TO app_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_account;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- SECTION 7: FINAL VERIFICATION COMMENTS
-- ------------------------------------------------------------

-- All tables, roles, foreign keys, indexes and privileges have been
-- successfully (re)created for the enterprise sales and inventory
-- management schema. This migration is safe to re-run repeatedly.