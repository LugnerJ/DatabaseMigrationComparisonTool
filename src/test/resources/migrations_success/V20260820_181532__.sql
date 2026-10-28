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
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2) CHECK (budget >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0.00),
    commission_pct NUMERIC(3, 2),
    job_title VARCHAR(50) NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(50) NOT NULL,
    state_province VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL CHECK (units_in_stock >= 0),
    units_on_order INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    product_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    freight_charge NUMERIC(8, 2) DEFAULT 0.00,
    shipping_address VARCHAR(150),
    shipping_city VARCHAR(50),
    shipping_country VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    execution_context TEXT
);

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (department_name, location, budget) 
VALUES ('Executive', 'New York', 1000000.00);

INSERT INTO departments (department_name, location, budget) 
VALUES ('Research and Development', 'San Francisco', 750000.00);

INSERT INTO departments (department_name, location, budget) 
VALUES ('Sales and Marketing', 'Chicago', 500000.00);

INSERT INTO departments (department_name, location, budget) 
VALUES ('Human Resources', 'Boston', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_manager) 
VALUES (1, 'Jane', 'Doe', 'jane.doe@example.com', '555-0100', '2015-06-01', 120000.00, 'Chief Executive Officer', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_manager) 
VALUES (2, 'John', 'Smith', 'john.smith@example.com', '555-0200', '2017-03-15', 95000.00, 'Lead Architect', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_manager) 
VALUES (3, 'Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', '2019-08-20', 80000.00, 'Sales Director', TRUE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, address_line1, city, postal_code, country, credit_limit) 
VALUES ('Acme Corporation', 'Roadrunner', 'Wile', 'wile.acme@example.com', '123 Desert Way', 'Phoenix', '85001', 'USA', 5000.00);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, address_line1, city, postal_code, country, credit_limit) 
VALUES ('Globex Corporation', 'Hank', 'Scorpio', 'hank@globex.com', '742 Evergreen Terrace', 'Springfield', '97477', 'USA', 10000.00);

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components');

INSERT INTO categories (category_name, description) 
VALUES ('Software', 'Operating systems, productivity software, and games');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, product_details) 
VALUES (1, 'Quantum Processor X1', 'ELEC-QPX1-001', 299.99, 150, 'Next-generation quantum processing unit');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, product_details) 
VALUES (1, 'Neural Interface Headset', 'ELEC-NIH-002', 499.50, 75, 'Direct neural connection input device');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, product_details) 
VALUES (2, 'Enterprise OS v10', 'SOFT-EOS10-001', 199.00, 500, 'Secure operating system for enterprise servers');

INSERT INTO orders (customer_id, employee_id, status, freight_charge, shipping_address, shipping_city, shipping_country) 
VALUES (1, 3, 'Processing', 25.00, '123 Desert Way', 'Phoenix', 'USA');

INSERT INTO orders (customer_id, employee_id, status, freight_charge, shipping_address, shipping_city, shipping_country) 
VALUES (2, 3, 'Shipped', 45.50, '742 Evergreen Terrace', 'Springfield', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 299.99, 2, 0.05);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 3, 199.00, 1, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (2, 2, 499.50, 4, 0.10);

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values, execution_context) 
VALUES ('departments', 'INSERT', 1, 'system', NULL, 'department_id: 1, name: Executive', 'Initial seed migration');

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values, execution_context) 
VALUES ('departments', 'INSERT', 2, 'system', NULL, 'department_id: 2, name: R&D', 'Initial seed migration');

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values, execution_context) 
VALUES ('departments', 'INSERT', 3, 'system', NULL, 'department_id: 3, name: Sales', 'Initial seed migration')