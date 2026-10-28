DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100) NOT NULL,
    performance_score INTEGER,
    metadata TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL,
    category VARCHAR(100) NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    customer_name VARCHAR(150) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payload TEXT
);

INSERT INTO departments (department_code, department_name, location_city, budget) 
VALUES 
('ENG-01', 'Core Engineering', 'San Francisco', 5000000.00),
('SAL-01', 'Global Sales', 'New York', 3000000.00),
('HR-01', 'Human Resources', 'Chicago', 1000000.00),
('MKT-01', 'Digital Marketing', 'Austin', 1500000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, performance_score) 
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2020-01-15', 125000.50, 'Senior Architect', 5),
(1, 'Bob', 'Jones', 'bob.jones@enterprise.com', '2021-06-01', 95000.00, 'Software Engineer', 4),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2019-11-20', 110000.00, 'Sales Director', 5),
(3, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2022-03-10', 85000.00, 'HR Manager', 4),
(4, 'Evan', 'Wright', 'evan.wright@enterprise.com', '2023-01-05', 90000.00, 'Marketing Specialist', 3);

INSERT INTO products (sku, product_name, description, unit_price, stock_quantity, category) 
VALUES 
('SKU-SRV-001', 'Enterprise Server Rack', 'High performance rack server with dual processors', 2500.00, 50, 'Hardware'),
('SKU-SW-002', 'Cloud IDE License - Annual', 'Development environment cloud subscription', 150.00, 500, 'Software'),
('SKU-SEC-003', 'Hardware Security Key', 'FIDO2 compliant authentication hardware token', 45.00, 1000, 'Security'),
('SKU-NET-004', 'Managed Switch 24-Port', 'Enterprise grade gigabit managed network switch', 450.00, 120, 'Hardware');

INSERT INTO orders (employee_id, customer_name, status, shipping_address, total_amount) 
VALUES 
(3, 'Acme Corporation', 'COMPLETED', '123 Industrial Parkway, Metropolis, NY', 5450.00),
(3, 'Globex Corporation', 'PROCESSING', '456 Atomic Way, Sector 7, TX', 1500.00),
(5, 'Stark Industries', 'PENDING', '10880 Malibu Point, Malibu, CA', 45000.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage) 
VALUES 
(1, 1, 2, 2500.00, 0.00),
(1, 3, 10, 45.00, 0.00),
(2, 2, 10, 150.00, 0.00),
(3, 1, 18, 2500.00, 10.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, performed_by, payload) 
VALUES 
('departments', 'INSERT', 1, 'migration_admin', 'Initial population of core departments'),
('employees', 'INSERT', 1, 'migration_admin', 'Onboarded initial executive staff');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT '';

ALTER TABLE products DROP COLUMN IF EXISTS discontinued;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE NOT NULL;

ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'PROCESSING';

UPDATE employees SET salary = salary * 1.05 WHERE performance_score = 5;

UPDATE products SET stock_quantity = stock_quantity + 50 WHERE category = 'Security';

DELETE FROM audit_logs WHERE record_id > 100;

SELECT d.department_name, COUNT(e.employee_id) AS total_employees, AVG(e.salary) AS average_salary 
FROM departments d 
LEFT JOIN employees e ON d.department_id = e.department_id 
GROUP BY d.department_name 
HAVING COUNT(e.employee_id) >= 0;

SELECT o.order_id, o.customer_name, p.product_name, oi.quantity, oi.unit_price 
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id 
JOIN products p ON oi.product_id = p.product_id 
WHERE o.total_amount > 100.00