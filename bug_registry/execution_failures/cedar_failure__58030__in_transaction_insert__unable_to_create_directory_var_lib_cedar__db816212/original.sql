CREATE ROLE migration_user_1 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_user_2 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_user_3 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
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
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    department VARCHAR(50) DEFAULT 'General',
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30),
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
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
    category_id INTEGER REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INTEGER DEFAULT 0,
    units_on_order INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INTEGER,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50)
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_user_1;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO migration_user_1;

GRANT SELECT ON employees TO migration_user_2;
GRANT SELECT ON customers TO migration_user_2;
GRANT SELECT ON categories TO migration_user_2;
GRANT SELECT ON products TO migration_user_2;
GRANT SELECT, INSERT, UPDATE ON orders TO migration_user_2;
GRANT SELECT, INSERT, UPDATE ON order_items TO migration_user_2;
GRANT SELECT ON audit_log TO migration_user_2;

GRANT SELECT ON products TO migration_user_3;
GRANT SELECT ON categories TO migration_user_3;
GRANT SELECT, INSERT ON orders TO migration_user_3;
GRANT SELECT, INSERT ON order_items TO migration_user_3;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00, 'Engineering');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 82000.00, 'Management');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) 
VALUES ('Acme Corp', 'Wile Coyote', 'Procurement Officer', '123 Desert Rd', 'Phoenix', 'USA', '555-0192', 15000.00);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) 
VALUES ('Globex Corporation', 'Hank Scorpio', 'CEO', '456 Volcano Lair', 'Cypress', 'USA', '555-0183', 50000.00);

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components.');

INSERT INTO categories (category_name, description) 
VALUES ('Hardware', 'Tools, fasteners, and heavy hardware supplies.');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, reorder_level) 
VALUES ('Quantum Processor', 1, 999.99, 45, 10);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, reorder_level) 
VALUES ('Titanium Bolt', 2, 2.50, 1500, 200);

INSERT INTO orders (customer_id, employee_id, required_date, ship_name, ship_address, ship_city, ship_country) 
VALUES (1, 1, '2023-12-31', 'Acme Corp', '123 Desert Rd', 'Phoenix', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 999.99, 2, 0.05);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 2, 2.50, 100, 0.00);

INSERT INTO audit_log (table_name, operation, record_id, details) 
VALUES ('orders', 'INSERT', 1, 'Initial order creation for Acme Corp');

ALTER TABLE employees ALTER COLUMN department SET DEFAULT 'General Administration';
ALTER TABLE customers ALTER COLUMN country SET DEFAULT 'USA';
ALTER TABLE products ALTER COLUMN unit_price SET DEFAULT 1.00;
ALTER TABLE orders ALTER COLUMN freight SET DEFAULT 5.00;

REVOKE DELETE ON orders FROM migration_user_2;
REVOKE DELETE ON order_items FROM migration_user_2;
REVOKE INSERT, UPDATE ON orders FROM migration_user_3;

SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM products WHERE discontinued = FALSE;
SELECT SUM(units_in_stock) FROM products;