DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS inventory_transactions CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(14,2) DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(30),
    address TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    supplier_id INTEGER REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_product_category UNIQUE (product_id, category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address_id INTEGER REFERENCES customer_addresses(address_id),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_percent NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(30) NOT NULL,
    quantity_change INTEGER NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    performed_by INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readwrite_role;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_auditor_role;
CREATE ROLE app_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE suppliers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin_role;

GRANT SELECT ON TABLE departments TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE customers TO app_readonly_role;
GRANT SELECT ON TABLE customer_addresses TO app_readonly_role;
GRANT SELECT ON TABLE categories TO app_readonly_role;
GRANT SELECT ON TABLE suppliers TO app_readonly_role;
GRANT SELECT ON TABLE products TO app_readonly_role;
GRANT SELECT ON TABLE product_categories TO app_readonly_role;
GRANT SELECT ON TABLE orders TO app_readonly_role;
GRANT SELECT ON TABLE order_items TO app_readonly_role;
GRANT SELECT ON TABLE inventory_transactions TO app_readonly_role;
GRANT SELECT ON TABLE audit_log TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_transactions TO app_readwrite_role;

GRANT SELECT ON TABLE audit_log TO app_auditor_role;
GRANT SELECT ON TABLE orders TO app_auditor_role;
GRANT SELECT ON TABLE order_items TO app_auditor_role;
GRANT SELECT ON TABLE inventory_transactions TO app_auditor_role;

REVOKE ALL PRIVILEGES ON TABLE audit_log FROM app_readwrite_role;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_log FROM app_admin_role;
GRANT INSERT ON TABLE audit_log TO app_admin_role;

ALTER TABLE employees OWNER TO app_admin_role;
ALTER TABLE departments OWNER TO app_admin_role;
ALTER TABLE customers OWNER TO app_admin_role;
ALTER TABLE orders OWNER TO app_admin_role;
ALTER TABLE products OWNER TO app_admin_role;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_products_supplier_id ON products(supplier_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_transactions_product_id ON inventory_transactions(product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);