DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS inventory_transactions CASCADE;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_title VARCHAR(150) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_empdept_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_empdept_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_department UNIQUE (employee_id, department_id)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_address_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(30),
    address TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id) REFERENCES product_categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    category_id BIGINT NOT NULL,
    supplier_id BIGINT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id) ON DELETE CASCADE,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address_id BIGINT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_address FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(address_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orderitem_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_change INTEGER NOT NULL,
    reference_order_id BIGINT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT fk_inventory_order FOREIGN KEY (reference_order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite_user;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_departments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE suppliers TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin_user;

GRANT SELECT ON TABLE departments TO app_readonly_user;
GRANT SELECT ON TABLE employees TO app_readonly_user;
GRANT SELECT ON TABLE employee_departments TO app_readonly_user;
GRANT SELECT ON TABLE customers TO app_readonly_user;
GRANT SELECT ON TABLE customer_addresses TO app_readonly_user;
GRANT SELECT ON TABLE suppliers TO app_readonly_user;
GRANT SELECT ON TABLE product_categories TO app_readonly_user;
GRANT SELECT ON TABLE products TO app_readonly_user;
GRANT SELECT ON TABLE orders TO app_readonly_user;
GRANT SELECT ON TABLE order_items TO app_readonly_user;
GRANT SELECT ON TABLE inventory_transactions TO app_readonly_user;
GRANT SELECT ON TABLE audit_logs TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_transactions TO app_readwrite_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_readwrite_user;

GRANT SELECT ON TABLE orders TO app_reporting_user;
GRANT SELECT ON TABLE order_items TO app_reporting_user;
GRANT SELECT ON TABLE products TO app_reporting_user;
GRANT SELECT ON TABLE customers TO app_reporting_user;
GRANT SELECT ON TABLE employees TO app_reporting_user;
GRANT SELECT ON TABLE inventory_transactions TO app_reporting_user;

REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM app_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE departments FROM app_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE employees FROM app_readonly_user;

ALTER TABLE employees OWNER TO app_admin_user;
ALTER TABLE departments OWNER TO app_admin_user;
ALTER TABLE customers OWNER TO app_admin_user;
ALTER TABLE products OWNER TO app_admin_user;
ALTER TABLE orders OWNER TO app_admin_user;