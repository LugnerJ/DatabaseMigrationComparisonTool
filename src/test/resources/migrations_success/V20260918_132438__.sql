DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_audit_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30),
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    account_status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    preferences JSON DEFAULT '{}'::json,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    display_order INTEGER DEFAULT 0 NOT NULL,
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER NOT NULL,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    units_in_stock SMALLINT DEFAULT 0 NOT NULL,
    units_on_order SMALLINT DEFAULT 0 NOT NULL,
    reorder_level SMALLINT DEFAULT 0 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    product_attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INTEGER,
    freight NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    payment_details JSON DEFAULT '{}'::json,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity SMALLINT DEFAULT 1 NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    item_status VARCHAR(30) DEFAULT 'PROCESSING' NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_audit_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_audit_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_audit_user;
GRANT INSERT ON audit_logs TO migration_app_user;

REVOKE ALL ON employees FROM migration_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_app_user