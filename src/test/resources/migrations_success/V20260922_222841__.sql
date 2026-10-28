DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(120) NOT NULL,
    category_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(150),
    contact_phone VARCHAR(50),
    address_line1 VARCHAR(200),
    address_line2 VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary NUMERIC(12,2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(200),
    address_line2 VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    category_id INTEGER,
    supplier_id INTEGER,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    employee_id INTEGER,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address VARCHAR(250),
    shipping_city VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_readwrite_user;
DROP USER IF EXISTS app_readonly_user;
DROP USER IF EXISTS app_audit_user;

CREATE USER app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

REVOKE ALL PRIVILEGES ON categories FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON suppliers FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON employees FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON customers FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON products FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON orders FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON order_items FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly_user;

REVOKE ALL PRIVILEGES ON categories FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON suppliers FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON employees FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON customers FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON products FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON orders FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON order_items FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readwrite_user;

GRANT ALL PRIVILEGES ON categories TO app_admin_user;
GRANT ALL PRIVILEGES ON suppliers TO app_admin_user;
GRANT ALL PRIVILEGES ON employees TO app_admin_user;
GRANT ALL PRIVILEGES ON customers TO app_admin_user;
GRANT ALL PRIVILEGES ON products TO app_admin_user;
GRANT ALL PRIVILEGES ON orders TO app_admin_user;
GRANT ALL PRIVILEGES ON order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_user;

GRANT SELECT, INSERT, UPDATE ON categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON suppliers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_readwrite_user;

GRANT SELECT ON categories TO app_readonly_user;
GRANT SELECT ON suppliers TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;

GRANT SELECT, INSERT ON audit_log TO app_audit_user;
GRANT SELECT ON categories TO app_audit_user;
GRANT SELECT ON suppliers TO app_audit_user;
GRANT SELECT ON employees TO app_audit_user;
GRANT SELECT ON customers TO app_audit_user;
GRANT SELECT ON products TO app_audit_user;
GRANT SELECT ON orders TO app_audit_user;
GRANT SELECT ON order_items TO app_audit_user;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_audit_user;