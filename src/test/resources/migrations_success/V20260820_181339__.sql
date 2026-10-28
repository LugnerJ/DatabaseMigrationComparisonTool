CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INTEGER,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INTEGER,
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(100) NOT NULL,
    ship_address VARCHAR(200) NOT NULL,
    ship_city VARCHAR(50) NOT NULL,
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', 75000.00, 'Sales');

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Bob', 'Jones', 'bob.jones@example.com', 82000.00, 'Engineering');

INSERT INTO customers (company_name, contact_name, address, city, country, phone) 
VALUES ('Acme Corp', 'Road Runner', '123 Desert Way', 'Phoenix', 'USA', '555-0100');

INSERT INTO customers (company_name, contact_name, address, city, country, phone) 
VALUES ('Globex', 'Hank Scorpio', '742 Evergreen Terrace', 'Springfield', 'USA', '555-0200');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components');

INSERT INTO categories (category_name, description) 
VALUES ('Books', 'Paperback and hardcover literature');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock) 
VALUES ('Quantum Laptop', 1, 1200.00, 15);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock) 
VALUES ('PostgreSQL Guide', 2, 45.50, 100);

INSERT INTO orders (customer_id, employee_id, ship_name, ship_address, ship_city, ship_country) 
VALUES (1, 1, 'Acme Corp', '123 Desert Way', 'Phoenix', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 1200.00, 1, 0.05);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 2, 45.50, 2, 0.00);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO report_user;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO report_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON categories TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON employees TO report_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE customers ADD COLUMN website VARCHAR(150);
ALTER TABLE customers DROP COLUMN website;
ALTER TABLE products ADD COLUMN weight NUMERIC(8, 2);
ALTER TABLE products DROP COLUMN weight;

COMMIT;

CREATE TABLE temporary_metrics_cache (
    cache_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(100) NOT NULL,
    metric_value NUMERIC(15, 4) NOT NULL,
    calculated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO temporary_metrics_cache (metric_name, metric_value)
SELECT 'total_inventory_value', SUM(unit_price * units_in_stock) FROM products;

INSERT INTO temporary_metrics_cache (metric_name, metric_value)
SELECT 'total_employees', COUNT(*) FROM employees;

DROP TABLE temporary_metrics_cache CASCADE;

COMMIT;