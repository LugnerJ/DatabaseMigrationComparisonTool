-- =========================================================================
-- COMPLEX MIGRATION: E-COMMERCE PLATFORM SCHEMA, ROLES AND PERMISSIONS
-- =========================================================================

-- -------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_reporting;
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_integration;
CREATE ROLE app_integration WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- -------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER, NO CASCADE)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;

-- -------------------------------------------------------------------------
-- SECTION 3: TABLE CREATION - CATEGORIES
-- -------------------------------------------------------------------------
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- SECTION 4: TABLE CREATION - SUPPLIERS
-- -------------------------------------------------------------------------
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(200) NOT NULL,
    contact_phone VARCHAR(50),
    supplier_address TEXT,
    country_of_origin VARCHAR(100),
    is_preferred_supplier BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- SECTION 5: TABLE CREATION - WAREHOUSES
-- -------------------------------------------------------------------------
CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    warehouse_location VARCHAR(250) NOT NULL,
    total_capacity INTEGER NOT NULL DEFAULT 0,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- SECTION 6: TABLE CREATION - PRODUCTS
-- -------------------------------------------------------------------------
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(250) NOT NULL,
    product_sku VARCHAR(100) NOT NULL UNIQUE,
    category_id INTEGER,
    supplier_id INTEGER,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_weight NUMERIC(10,3),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_products_unit_price_positive CHECK (unit_price >= 0),
    CONSTRAINT chk_products_quantity_non_negative CHECK (quantity_in_stock >= 0)
);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id);

-- -------------------------------------------------------------------------
-- SECTION 7: TABLE CREATION - EMPLOYEES (SELF REFERENCING MANAGER)
-- -------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(200) NOT NULL UNIQUE,
    job_title VARCHAR(150),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_salary NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    is_active_employee BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

-- -------------------------------------------------------------------------
-- SECTION 8: TABLE CREATION - CUSTOMERS
-- -------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(200) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip_customer BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- SECTION 9: TABLE CREATION - ORDERS
-- -------------------------------------------------------------------------
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_cost NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_orders_status_valid CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED'))
);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- -------------------------------------------------------------------------
-- SECTION 10: TABLE CREATION - ORDER ITEMS
-- -------------------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12,2) NOT NULL,
    line_subtotal NUMERIC(14,2) NOT NULL,
    CONSTRAINT chk_order_items_quantity_positive CHECK (quantity_ordered > 0)
);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

-- -------------------------------------------------------------------------
-- SECTION 11: TABLE CREATION - INVENTORY
-- -------------------------------------------------------------------------
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    quantity_available INTEGER NOT NULL DEFAULT 0,
    last_stock_check TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_inventory_quantity_non_negative CHECK (quantity_available >= 0)
);

ALTER TABLE inventory
    ADD CONSTRAINT fk_inventory_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory
    ADD CONSTRAINT fk_inventory_warehouse
    FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id);

-- -------------------------------------------------------------------------
-- SECTION 12: TABLE CREATION - AUDIT LOG
-- -------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    affected_table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_row_data TEXT,
    new_row_data TEXT,
    CONSTRAINT chk_audit_operation_valid CHECK (operation_type IN ('INSERT','UPDATE','DELETE'))
);

-- -------------------------------------------------------------------------
-- SECTION 13: SCHEMA PRIVILEGES AND OWNERSHIP
-- -------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly, app_reporting, app_integration;
GRANT CREATE ON SCHEMA public TO app_admin;

-- -------------------------------------------------------------------------
-- SECTION 14: TABLE LEVEL PRIVILEGES
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories, suppliers, warehouses, products, employees, customers, orders, order_items, inventory, audit_log TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON categories, suppliers, warehouses, products, employees, customers, orders, order_items, inventory, audit_log TO app_readonly;

GRANT SELECT ON products, categories, orders, order_items, customers, inventory TO app_reporting;

GRANT SELECT, INSERT, UPDATE ON orders, order_items, inventory, products TO app_integration;
GRANT USAGE, SELECT ON orders_order_id_seq, order_items_order_item_id_seq, inventory_inventory_id_seq TO app_integration;

-- -------------------------------------------------------------------------
-- SECTION 15: FINAL SANITY GRANTS FOR AUDIT LOGGING ACCESS
-- -------------------------------------------------------------------------
GRANT INSERT ON audit_log TO app_readwrite, app_integration;
GRANT SELECT ON audit_log TO app_reporting;