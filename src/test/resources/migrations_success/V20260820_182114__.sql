DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_details CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date DATE,
    shipped_date DATE,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    item_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_details (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    item_id INTEGER REFERENCES inventory_items(item_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    execution_time TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

INSERT INTO departments (department_code, department_name, budget) VALUES 
('HR', 'Human Resources', 500000.00),
('ENG', 'Engineering and Development', 2500000.00),
('SAL', 'Sales and Marketing', 1200000.00),
('FIN', 'Finance and Accounting', 800000.00),
('OPS', 'Operations and Logistics', 1500000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score, is_active) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@company.com', '2019-03-15', 75000.00, 4, TRUE),
(2, 'Bob', 'Johnson', 'bob.johnson@company.com', '2020-06-01', 110000.00, 5, TRUE),
(3, 'Charlie', 'Brown', 'charlie.brown@company.com', '2021-01-10', 85000.00, 3, TRUE),
(4, 'Diana', 'Prince', 'diana.prince@company.com', '2018-11-20', 125000.00, 5, TRUE),
(5, 'Evan', 'Wright', 'evan.wright@company.com', '2022-05-14', 65000.00, 4, TRUE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, credit_limit) VALUES 
('Acme Corp', 'John', 'Doe', 'jdoe@acmecorp.com', '555-0101', 15000.00),
('Globex Corporation', 'Jane', 'Smith', 'jsmith@globex.com', '555-0202', 25000.00),
('Initech', 'Peter', 'Gibbons', 'pgibbons@initech.com', '555-0303', 10000.00),
('Umbrella Corporation', 'Albert', 'Wesker', 'awesker@umbrella.com', '555-0404', 50000.00),
('Stark Industries', 'Pepper', 'Potts', 'ppotts@stark.com', '555-0505', 100000.00);

INSERT INTO inventory_items (sku, item_name, unit_price, stock_quantity, reorder_level) VALUES 
('SKU-001', 'Enterprise Server Blade', 2500.00, 45, 10),
('SKU-002', 'Managed Switch 24-Port', 450.00, 120, 25),
('SKU-003', 'Cat6 Ethernet Cable 50ft', 25.50, 500, 100),
('SKU-004', 'Ergonomic Office Chair', 350.00, 80, 15),
('SKU-005', 'Standing Desk Frame', 600.00, 30, 8);

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, status, total_amount, shipping_address) VALUES 
(1, 3, '2023-01-15', '2023-01-12', 'COMPLETED', 2975.50, '123 Acme Way, Metropolis'),
(2, 3, '2023-02-01', '2023-01-28', 'COMPLETED', 900.00, '456 Globex Blvd, Gotham'),
(3, 3, '2023-03-10', NULL, 'PROCESSING', 700.00, '789 Initech Pkwy, Austin'),
(4, 3, '2023-04-05', '2023-04-01', 'COMPLETED', 5000.00, '321 Raccoon City'),
(5, 3, '2023-05-20', NULL, 'PENDING', 3100.00, '10880 Malibu Point, Malibu');

INSERT INTO order_details (order_id, item_id, unit_price, quantity, discount) VALUES 
(1, 1, 2500.00, 1, 0.00),
(1, 3, 25.50, 19, 0.05),
(2, 2, 450.00, 2, 0.00),
(3, 4, 350.00, 2, 0.10),
(4, 1, 2500.00, 2, 0.00),
(5, 4, 350.00, 4, 0.00),
(5, 5, 600.00, 2, 0.00);

INSERT INTO audit_logs (table_name, operation_type, payload) VALUES 
('departments', 'BULK_INSERT', 'Initialized departments table with 5 records'),
('employees', 'BULK_INSERT', 'Initialized employees table with 5 records'),
('customers', 'BULK_INSERT', 'Initialized customers table with 5 records'),
('inventory_items', 'BULK_INSERT', 'Initialized inventory_items table with 5 records'),
('orders', 'BULK_INSERT', 'Initialized orders table with 5 records');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_analyst;

GRANT SELECT, INSERT, UPDATE ON orders, order_details, customers TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

SELECT 
    d.department_name, 
    COUNT(e.employee_id) AS total_employees,
    AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT 
    c.company_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.company_name
HAVING SUM(o.total_amount) > 1000.00