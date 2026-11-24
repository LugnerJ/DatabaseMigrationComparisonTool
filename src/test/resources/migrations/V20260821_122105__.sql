DROP DATABASE IF EXISTS corporate_erp_db;
CREATE DATABASE corporate_erp_db;

DROP ROLE IF EXISTS erp_admin_user;
CREATE ROLE erp_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS erp_readonly_user;
CREATE ROLE erp_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS erp_readwrite_user;
CREATE ROLE erp_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS erp_reporting_user;
CREATE ROLE erp_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS hr_management CASCADE;
CREATE SCHEMA hr_management;

DROP SCHEMA IF EXISTS sales_operations CASCADE;
CREATE SCHEMA sales_operations;

DROP SCHEMA IF EXISTS inventory_tracking CASCADE;
CREATE SCHEMA inventory_tracking;

DROP TABLE IF EXISTS hr_management.departments;
CREATE TABLE hr_management.departments (
    department_id BIGINT NOT NULL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_budget NUMERIC(15,2) NOT NULL DEFAULT 0,
    department_location VARCHAR(200),
    department_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_is_active BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS hr_management.employees;
CREATE TABLE hr_management.employees (
    employee_id BIGINT NOT NULL PRIMARY KEY,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(200) NOT NULL UNIQUE,
    employee_phone_number VARCHAR(30),
    employee_hire_date DATE NOT NULL,
    employee_salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    employee_department_id BIGINT,
    employee_manager_id BIGINT,
    employee_is_active BOOLEAN NOT NULL DEFAULT TRUE,
    employee_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr_management.employee_audit_log;
CREATE TABLE hr_management.employee_audit_log (
    audit_log_id BIGINT NOT NULL PRIMARY KEY,
    employee_reference_id BIGINT NOT NULL,
    audit_action_type VARCHAR(50) NOT NULL,
    audit_action_description TEXT,
    audit_performed_by VARCHAR(150),
    audit_performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS sales_operations.customers;
CREATE TABLE sales_operations.customers (
    customer_id BIGINT NOT NULL PRIMARY KEY,
    customer_company_name VARCHAR(200) NOT NULL,
    customer_contact_name VARCHAR(150),
    customer_email_address VARCHAR(200) NOT NULL UNIQUE,
    customer_billing_address TEXT,
    customer_shipping_address TEXT,
    customer_credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    customer_registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    customer_is_vip BOOLEAN NOT NULL DEFAULT FALSE
);

DROP TABLE IF EXISTS sales_operations.orders;
CREATE TABLE sales_operations.orders (
    order_id BIGINT NOT NULL PRIMARY KEY,
    order_customer_id BIGINT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    order_shipping_cost NUMERIC(10,2) NOT NULL DEFAULT 0,
    order_notes TEXT,
    order_processed_by BIGINT
);

DROP TABLE IF EXISTS inventory_tracking.products;
CREATE TABLE inventory_tracking.products (
    product_id BIGINT NOT NULL PRIMARY KEY,
    product_sku_code VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    product_description TEXT,
    product_unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    product_quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    product_reorder_threshold INTEGER NOT NULL DEFAULT 10,
    product_supplier_name VARCHAR(200),
    product_last_restocked_at TIMESTAMP
);

DROP TABLE IF EXISTS sales_operations.order_items;
CREATE TABLE sales_operations.order_items (
    order_item_id BIGINT NOT NULL PRIMARY KEY,
    order_item_order_id BIGINT NOT NULL,
    order_item_product_id BIGINT NOT NULL,
    order_item_quantity INTEGER NOT NULL DEFAULT 1,
    order_item_unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    order_item_discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0,
    order_item_line_total NUMERIC(14,2) NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS inventory_tracking.warehouse_locations;
CREATE TABLE inventory_tracking.warehouse_locations (
    warehouse_location_id BIGINT NOT NULL PRIMARY KEY,
    warehouse_name VARCHAR(200) NOT NULL,
    warehouse_address TEXT,
    warehouse_capacity_units INTEGER NOT NULL DEFAULT 0,
    warehouse_manager_employee_id BIGINT
);

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (employee_department_id)
    REFERENCES hr_management.departments (department_id);

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (employee_manager_id)
    REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.employee_audit_log
    ADD CONSTRAINT fk_audit_log_employee
    FOREIGN KEY (employee_reference_id)
    REFERENCES hr_management.employees (employee_id);

ALTER TABLE sales_operations.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (order_customer_id)
    REFERENCES sales_operations.customers (customer_id);

ALTER TABLE sales_operations.orders
    ADD CONSTRAINT fk_orders_processed_by_employee
    FOREIGN KEY (order_processed_by)
    REFERENCES hr_management.employees (employee_id);

ALTER TABLE sales_operations.order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_item_order_id)
    REFERENCES sales_operations.orders (order_id);

ALTER TABLE sales_operations.order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (order_item_product_id)
    REFERENCES inventory_tracking.products (product_id);

ALTER TABLE inventory_tracking.warehouse_locations
    ADD CONSTRAINT fk_warehouse_manager_employee
    FOREIGN KEY (warehouse_manager_employee_id)
    REFERENCES hr_management.employees (employee_id);

DROP INDEX IF EXISTS hr_management.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON hr_management.employees (employee_department_id);

DROP INDEX IF EXISTS sales_operations.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON sales_operations.orders (order_customer_id);

DROP INDEX IF EXISTS sales_operations.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON sales_operations.order_items (order_item_order_id);

DROP INDEX IF EXISTS inventory_tracking.idx_products_sku_code;
CREATE INDEX idx_products_sku_code ON inventory_tracking.products (product_sku_code);

GRANT USAGE ON SCHEMA hr_management TO erp_readonly_user, erp_readwrite_user, erp_reporting_user;
GRANT USAGE ON SCHEMA sales_operations TO erp_readonly_user, erp_readwrite_user, erp_reporting_user;
GRANT USAGE ON SCHEMA inventory_tracking TO erp_readonly_user, erp_readwrite_user, erp_reporting_user;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO erp_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA sales_operations TO erp_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA inventory_tracking TO erp_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_management TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA sales_operations TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA inventory_tracking TO erp_readwrite_user;

GRANT SELECT ON hr_management.employees TO erp_reporting_user;
GRANT SELECT ON hr_management.departments TO erp_reporting_user;
GRANT SELECT ON sales_operations.orders TO erp_reporting_user;
GRANT SELECT ON sales_operations.order_items TO erp_reporting_user;
GRANT SELECT ON inventory_tracking.products TO erp_reporting_user;

REVOKE ALL PRIVILEGES ON hr_management.employee_audit_log FROM erp_reporting_user;
REVOKE ALL PRIVILEGES ON hr_management.employee_audit_log FROM erp_readonly_user;

GRANT ALL PRIVILEGES ON SCHEMA hr_management TO erp_admin_user;
GRANT ALL PRIVILEGES ON SCHEMA sales_operations TO erp_admin_user;
GRANT ALL PRIVILEGES ON SCHEMA inventory_tracking TO erp_admin_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO erp_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sales_operations TO erp_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA inventory_tracking TO erp_admin_user;