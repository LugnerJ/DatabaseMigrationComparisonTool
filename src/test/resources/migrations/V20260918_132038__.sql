DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_clerk;
DROP USER IF EXISTS app_viewer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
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
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_details TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    session_info TEXT
);

GRANT CONNECT ON DATABASE postgres TO app_admin, app_clerk, app_viewer;
GRANT USAGE ON SCHEMA public TO app_admin, app_clerk, app_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers, orders, order_items TO app_clerk;
GRANT SELECT ON products, categories, employees, audit_logs TO app_clerk;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_clerk;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(60);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(60);
ALTER TABLE customers ALTER COLUMN company_name SET DATA TYPE VARCHAR(120);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(180);
ALTER TABLE orders ALTER COLUMN order_status SET DATA TYPE VARCHAR(40);

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('John', 'Doe', 'john.doe@company.local', 75000.00, 'Executive');

INSERT INTO employees (first_name, last_name, email, salary, department) 
VALUES ('Jane', 'Smith', 'jane.smith@company.local', 65000.00, 'Sales');

INSERT INTO customers (company_name, contact_name, contact_title, city, country, credit_limit) 
VALUES ('Global Trade LLC', 'Alice Johnson', 'Director', 'New York', 'USA', 25000.00);

INSERT INTO customers (company_name, contact_name, contact_title, city, country, credit_limit) 
VALUES ('Euro Imports', 'Bob Builder', 'Manager', 'Berlin', 'Germany', 15000.00);

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets and components');

INSERT INTO categories (category_name, description) 
VALUES ('Office Supplies', 'Paper, pens, desks and chairs');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, product_details) 
VALUES ('Wireless Mouse', 1, 29.99, 150, 'Ergonomic wireless mouse with USB receiver');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, product_details) 
VALUES ('Standing Desk', 2, 349.99, 25, 'Adjustable height electric standing desk');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (1, 2, 15.50, 'Global Trade LLC', '123 Broadway', 'New York', 'USA', 'Processing');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 29.99, 2, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 2, 349.99, 1, 0.05);

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, session_info) 
VALUES ('orders', 'INSERT', 1, NULL, '{"order_id": 1, "status": "Processing"}', 'Initial migration load');