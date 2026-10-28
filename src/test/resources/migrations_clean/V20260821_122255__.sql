DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

DROP SCHEMA IF EXISTS hr;
CREATE SCHEMA hr;

DROP SCHEMA IF EXISTS sales;
CREATE SCHEMA sales;

DROP SCHEMA IF EXISTS inventory;
CREATE SCHEMA inventory;

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_admin;
CREATE ROLE sales_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS inventory_manager;
CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_analyst;
CREATE ROLE readonly_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_account;
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS hr.departments;
CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150),
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

DROP TABLE IF EXISTS hr.employees;
CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER,
    manager_id INTEGER,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

DROP TABLE IF EXISTS hr.salaries_history;
CREATE TABLE hr.salaries_history (
    history_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    old_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT now(),
    changed_by VARCHAR(100)
);

ALTER TABLE hr.salaries_history
    ADD CONSTRAINT fk_salaries_history_employee FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

DROP TABLE IF EXISTS sales.customers;
CREATE TABLE sales.customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    registered_at TIMESTAMP NOT NULL DEFAULT now()
);

DROP TABLE IF EXISTS sales.orders;
CREATE TABLE sales.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING'
);

ALTER TABLE sales.orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES sales.customers (customer_id);

DROP TABLE IF EXISTS sales.order_items;
CREATE TABLE sales.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES sales.orders (order_id);

DROP TABLE IF EXISTS sales.payments;
CREATE TABLE sales.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_date TIMESTAMP NOT NULL DEFAULT now(),
    amount NUMERIC(14,2) NOT NULL CHECK (amount >= 0),
    payment_method VARCHAR(40) NOT NULL DEFAULT 'CREDIT_CARD'
);

ALTER TABLE sales.payments
    ADD CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES sales.orders (order_id);

DROP TABLE IF EXISTS inventory.suppliers;
CREATE TABLE inventory.suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(150),
    contact_phone VARCHAR(30),
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

DROP TABLE IF EXISTS inventory.products;
CREATE TABLE inventory.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(60) NOT NULL UNIQUE,
    supplier_id INTEGER,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

ALTER TABLE inventory.products
    ADD CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES inventory.suppliers (supplier_id);

ALTER TABLE sales.order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES inventory.products (product_id);

DROP TABLE IF EXISTS inventory.warehouses;
CREATE TABLE inventory.warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    address VARCHAR(250),
    capacity INTEGER NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS inventory.stock_movements;
CREATE TABLE inventory.stock_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    movement_type VARCHAR(20) NOT NULL,
    quantity INTEGER NOT NULL,
    movement_date TIMESTAMP NOT NULL DEFAULT now()
);

ALTER TABLE inventory.stock_movements
    ADD CONSTRAINT fk_stock_movements_product FOREIGN KEY (product_id) REFERENCES inventory.products (product_id);

ALTER TABLE inventory.stock_movements
    ADD CONSTRAINT fk_stock_movements_warehouse FOREIGN KEY (warehouse_id) REFERENCES inventory.warehouses (warehouse_id);

DROP INDEX IF EXISTS hr.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON hr.employees (department_id);

DROP INDEX IF EXISTS hr.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON hr.employees (manager_id);

DROP INDEX IF EXISTS sales.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON sales.orders (customer_id);

DROP INDEX IF EXISTS sales.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON sales.order_items (order_id);

DROP INDEX IF EXISTS inventory.idx_stock_movements_product_id;
CREATE INDEX idx_stock_movements_product_id ON inventory.stock_movements (product_id);

DROP INDEX IF EXISTS inventory.idx_products_supplier_id;
CREATE INDEX idx_products_supplier_id ON inventory.products (supplier_id);

REVOKE ALL ON ALL TABLES IN SCHEMA hr FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA sales FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA inventory FROM PUBLIC;

GRANT USAGE ON SCHEMA hr TO hr_admin;
GRANT USAGE ON SCHEMA sales TO sales_admin;
GRANT USAGE ON SCHEMA inventory TO inventory_manager;
GRANT USAGE ON SCHEMA hr, sales, inventory TO readonly_analyst;
GRANT USAGE ON SCHEMA hr, sales, inventory TO app_service_account;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales TO sales_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA inventory TO inventory_manager;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO readonly_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO readonly_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA inventory TO readonly_analyst;

GRANT SELECT, INSERT, UPDATE ON sales.orders, sales.order_items, sales.customers, sales.payments TO app_service_account;
GRANT SELECT ON inventory.products, inventory.suppliers, inventory.warehouses TO app_service_account;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO sales_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA inventory TO inventory_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sales TO app_service_account;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA inventory TO readonly_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO readonly_analyst;