DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) CHECK (budget >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0.00),
    performance_score INTEGER CHECK (performance_score BETWEEN 1 AND 5),
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    registration_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(10, 2) CHECK (unit_price >= 0.00),
    units_in_stock INTEGER CHECK (units_in_stock >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE,
    specifications JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(log_timestamp);

INSERT INTO departments (department_code, department_name, budget) 
VALUES ('ENG-01', 'Engineering & Development', 1500000.00);

INSERT INTO departments (department_code, department_name, budget) 
VALUES ('SAL-01', 'Global Sales', 800000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score)
VALUES (1, 'Alice', 'Smith', 'alice.smith@company.internal', '2021-06-15', 95000.00, 5);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score)
VALUES (2, 'Bob', 'Johnson', 'bob.johnson@company.internal', '2022-01-10', 75000.00, 4);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone_number, credit_limit, is_preferred)
VALUES ('Acme Corp', 'Roadrunner', 'Wile', 'wile.c@acmecorp.com', '555-0199', 5000.00, TRUE);

INSERT INTO categories (category_name, description, display_order)
VALUES ('Hardware', 'Physical computer parts and devices', 1);

INSERT INTO products (category_id, product_sku, product_name, unit_price, units_in_stock, specifications)
VALUES (1, 'CPU-I7-1600', 'Quantum Processor i7', 350.00, 150, '{"cores": 8, "frequency": "4.2GHz"}');

INSERT INTO orders (customer_id, employee_id, shipping_address, freight_charge)
VALUES (1, 2, '123 Desert Canyon Way, Sector 4', 25.50);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES (1, 1, 350.00, 2, 0.05);

INSERT INTO audit_logs (table_name, operation_type, record_id, details)
VALUES ('products', 'INSERT', 1, 'Initial seeding of quantum processor inventory.');

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_reporter;

COMMIT;