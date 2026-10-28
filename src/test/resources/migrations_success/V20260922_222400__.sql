DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS migration_admin_user;
DROP ROLE IF EXISTS migration_readonly_user;
DROP ROLE IF EXISTS migration_service_user;

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(50),
    supplier_address TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    category_description TEXT,
    parent_category_id BIGINT NULL REFERENCES product_categories(category_id),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category_id BIGINT NOT NULL REFERENCES product_categories(category_id),
    supplier_id BIGINT NOT NULL REFERENCES suppliers(supplier_id),
    unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city_name VARCHAR(150) NOT NULL,
    state_province VARCHAR(150),
    postal_code VARCHAR(20) NOT NULL,
    country_name VARCHAR(150) NOT NULL,
    is_default_address BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_budget NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    department_id BIGINT NOT NULL REFERENCES employee_departments(department_id),
    hire_date DATE NOT NULL,
    salary_amount NUMERIC(12, 2) NOT NULL,
    manager_id BIGINT NULL REFERENCES employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    employee_id BIGINT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT NULL REFERENCES customer_addresses(address_id)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL,
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;

CREATE ROLE migration_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_admin_role;
CREATE ROLE migration_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite_role;
CREATE ROLE migration_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly_role;

GRANT ALL PRIVILEGES ON TABLE suppliers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_departments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin_role;

GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_readwrite_role;

GRANT SELECT ON TABLE suppliers TO app_readonly_role;
GRANT SELECT ON TABLE product_categories TO app_readonly_role;
GRANT SELECT ON TABLE products TO app_readonly_role;
GRANT SELECT ON TABLE customers TO app_readonly_role;
GRANT SELECT ON TABLE customer_addresses TO app_readonly_role;
GRANT SELECT ON TABLE employee_departments TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE orders TO app_readonly_role;
GRANT SELECT ON TABLE order_items TO app_readonly_role;
GRANT SELECT ON TABLE audit_logs TO app_readonly_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM app_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_readwrite_role;

ALTER TABLE products ALTER COLUMN quantity_in_stock SET DEFAULT 0;
ALTER TABLE orders ALTER COLUMN order_status SET DEFAULT 'PENDING';
ALTER TABLE customers ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;