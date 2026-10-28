DROP USER IF EXISTS db_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER db_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    salary NUMERIC(10, 2),
    department_id INT REFERENCES departments(department_id),
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(50) NOT NULL,
    state_province VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    freight_charge NUMERIC(8, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    stock_quantity INT NOT NULL,
    last_restock_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, location, budget) VALUES
('Executive', 'New York', 5000000.00),
('Engineering', 'San Francisco', 8000000.00),
('Sales', 'Chicago', 3000000.00),
('Human Resources', 'New York', 1500000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '2015-06-01', 'CEO', 250000.00, 1, NULL),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', '2017-03-15', 'Engineering Director', 180000.00, 2, 1),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', '2019-08-20', 'Sales Manager', 120000.00, 3, 1),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', '2020-01-10', 'HR Manager', 110000.00, 4, 1);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit) VALUES
('Acme Corp', 'John', 'Doe', 'john.doe@acme.com', '555-1000', '123 Main St', 'Metropolis', '10001', 'USA', 50000.00),
('Globex Corporation', 'Jane', 'Smith', 'jane.smith@globex.com', '555-2000', '456 Market St', 'Gotham', '10002', 'USA', 75000.00),
('Initech', 'Peter', 'Gibbons', 'peter.gibbons@initech.com', '555-3000', '789 Industrial Pkwy', 'Austin', '73301', 'USA', 25000.00);

INSERT INTO products (product_code, product_name, category, unit_price, cost_price, units_in_stock, reorder_level) VALUES
('PROD-001', 'Enterprise Server X1', 'Hardware', 3500.00, 2200.00, 15, 5),
('PROD-002', 'Cloud Gateway Router', 'Hardware', 850.00, 500.00, 40, 10),
('PROD-003', 'Database Optimizer Suite', 'Software', 1200.00, 150.00, 100, 20),
('PROD-004', 'Security Firewall Appliance', 'Hardware', 1500.00, 900.00, 25, 8);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, status, shipping_address, shipping_city, shipping_country, freight_charge) VALUES
(1, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Shipped', '123 Main St', 'Metropolis', 'USA', 150.00),
(2, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL, 'Processing', '456 Market St', 'Gotham', 'USA', 75.50),
(3, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL, 'Pending', '789 Industrial Pkwy', 'Austin', 'USA', 200.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 2, 3500.00, 0.05),
(1, 3, 5, 1200.00, 0.10),
(2, 2, 4, 850.00, 0.00),
(3, 4, 1, 1500.00, 0.00);

INSERT INTO inventory (product_id, warehouse_location, stock_quantity) VALUES
(1, 'WH-East', 15),
(2, 'WH-East', 40),
(3, 'WH-Central', 100),
(4, 'WH-West', 25);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin;
GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

REVOKE INSERT, UPDATE, DELETE ON products FROM data_analyst;
REVOKE INSERT, UPDATE, DELETE ON employees FROM app_user;
REVOKE ALL PRIVILEGES ON audit_logs FROM app_user;
REVOKE ALL PRIVILEGES ON audit_logs FROM data_analyst;

COMMIT