CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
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
    supplier_id INT,
    category_id INT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    units_in_stock INT DEFAULT 0 NOT NULL,
    units_on_order INT DEFAULT 0 NOT NULL,
    reorder_level INT DEFAULT 0 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    order_status VARCHAR(20) DEFAULT 'PENDING' NOT NULL
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    performed_by VARCHAR(50) NOT NULL,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    log_details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
REVOKE ALL ON audit_logs FROM app_user;
GRANT SELECT ON audit_logs TO migration_user;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2021-01-15', 75000.00, 'Engineering');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-05-20', 82000.00, 'Sales');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) 
VALUES ('Acme Corp', 'Wile Coyote', 'Purchasing Agent', '123 Desert Road', 'Phoenix', 'USA', '555-0192', 15000.00);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) 
VALUES ('Globex', 'Hank Scorpio', 'CEO', '789 Volcano Lair', 'San Francisco', 'USA', '555-9812', 50000.00);

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components');

INSERT INTO categories (category_name, description) 
VALUES ('Office Supplies', 'Paper, pens, desks, and general office utilities');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, reorder_level) 
VALUES ('Ergonomic Chair', 2, 199.99, 45, 10);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, reorder_level) 
VALUES ('Mechanical Keyboard', 1, 89.99, 120, 25);

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (1, 2, 15.50, 'Acme Corp', '123 Desert Road', 'Phoenix', 'USA', 'COMPLETED');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) 
VALUES (2, 1, 45.00, 'Globex', '789 Volcano Lair', 'San Francisco', 'USA', 'PROCESSING');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 199.99, 2, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (2, 2, 89.99, 5, 0.10);

INSERT INTO audit_logs (table_name, operation, performed_by, log_details) 
VALUES ('orders', 'INSERT', 'migration_user', 'Initial seed data inserted into orders and related tables.');