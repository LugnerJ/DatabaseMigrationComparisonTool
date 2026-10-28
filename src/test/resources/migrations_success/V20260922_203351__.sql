DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

CREATE TABLE employee_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    department_description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER REFERENCES employee_departments(department_id),
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(30),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_preferred_supplier BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER,
    category_description TEXT,
    display_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_sku VARCHAR(100) NOT NULL UNIQUE,
    product_description TEXT,
    category_id INTEGER REFERENCES product_categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8,3),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    company_name VARCHAR(200),
    tax_identification_number VARCHAR(50),
    customer_since DATE DEFAULT CURRENT_DATE,
    is_vip_customer BOOLEAN DEFAULT FALSE,
    credit_limit NUMERIC(12,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(50) NOT NULL DEFAULT 'shipping',
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default_address BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address_id INTEGER REFERENCES customer_addresses(address_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12,2) DEFAULT 0.00,
    tax_amount NUMERIC(12,2) DEFAULT 0.00,
    shipping_cost NUMERIC(10,2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order_time NUMERIC(12,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    discount_percentage NUMERIC(5,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    record_id INTEGER,
    action_type VARCHAR(50) NOT NULL,
    changed_by VARCHAR(150),
    change_description TEXT,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP ROLE IF EXISTS application_admin_role;
DROP ROLE IF EXISTS application_readonly_role;
DROP ROLE IF EXISTS application_readwrite_role;
DROP ROLE IF EXISTS sales_department_user;
DROP ROLE IF EXISTS reporting_service_user;

CREATE ROLE application_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE application_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_department_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE employee_departments TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE suppliers TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE product_categories TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE products TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE customers TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE orders TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE order_items TO application_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO application_admin_role;

GRANT SELECT ON TABLE employee_departments TO application_readonly_role;
GRANT SELECT ON TABLE employees TO application_readonly_role;
GRANT SELECT ON TABLE suppliers TO application_readonly_role;
GRANT SELECT ON TABLE product_categories TO application_readonly_role;
GRANT SELECT ON TABLE products TO application_readonly_role;
GRANT SELECT ON TABLE customers TO application_readonly_role;
GRANT SELECT ON TABLE customer_addresses TO application_readonly_role;
GRANT SELECT ON TABLE orders TO application_readonly_role;
GRANT SELECT ON TABLE order_items TO application_readonly_role;
GRANT SELECT ON TABLE audit_logs TO application_readonly_role;

GRANT SELECT, INSERT, UPDATE ON TABLE employee_departments TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO application_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO application_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_readwrite_role;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO sales_department_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO sales_department_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO sales_department_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO sales_department_user;
GRANT SELECT ON TABLE products TO sales_department_user;
GRANT SELECT ON TABLE product_categories TO sales_department_user;

GRANT SELECT ON TABLE orders TO reporting_service_user;
GRANT SELECT ON TABLE order_items TO reporting_service_user;
GRANT SELECT ON TABLE customers TO reporting_service_user;
GRANT SELECT ON TABLE products TO reporting_service_user;
GRANT SELECT ON TABLE employees TO reporting_service_user;
GRANT SELECT ON TABLE employee_departments TO reporting_service_user;
GRANT SELECT ON TABLE audit_logs TO reporting_service_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_department_user;

REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM sales_department_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE employees FROM sales_department_user;
REVOKE DELETE ON TABLE orders FROM sales_department_user;
REVOKE DELETE ON TABLE order_items FROM sales_department_user;

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE product_categories ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES product_categories(category_id);