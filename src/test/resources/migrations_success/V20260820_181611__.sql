DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(10, 2),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_rating INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    customer_name VARCHAR(100) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    shipping_address TEXT NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

INSERT INTO departments (department_name, budget) 
VALUES ('Executive', 1500000.00),
       ('Research and Development', 850000.00),
       ('Sales and Marketing', 650000.00),
       ('Human Resources', 300000.00),
       ('Information Technology', 950000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, performance_rating, is_active)
VALUES ('John', 'Doe', 'john.doe@enterprise.com', 1, 120000.00, '2015-06-01', 5, TRUE),
       ('Jane', 'Smith', 'jane.smith@enterprise.com', 2, 95000.00, '2017-03-15', 4, TRUE),
       ('Bob', 'Johnson', 'bob.johnson@enterprise.com', 3, 75000.00, '2019-08-20', 3, TRUE),
       ('Alice', 'Williams', 'alice.williams@enterprise.com', 4, 80000.00, '2020-01-10', 4, TRUE),
       ('Charlie', 'Brown', 'charlie.brown@enterprise.com', 5, 110000.00, '2018-11-05', 5, TRUE);

INSERT INTO products (product_code, product_name, unit_price, units_in_stock, details)
VALUES ('PRD-001', 'Enterprise Server Blade', 2500.00, 45, 'High performance blade server for enterprise virtualization setups with redundant power supplies.'),
       ('PRD-002', 'Cloud Storage Unit 10TB', 1200.00, 120, 'Scalable network attached storage unit with built-in encryption and RAID support.'),
       ('PRD-003', 'Managed Gigabit Switch 24P', 450.00, 85, 'Layer 3 managed switch with PoE+ support for enterprise networks.'),
       ('PRD-004', 'Workstation Pro Desktop', 1800.00, 60, 'High-end workstation featuring multi-core processor and dedicated graphics card.'),
       ('PRD-005', 'Wireless Access Point Enterprise', 250.00, 200, 'Dual-band Wi-Fi 6 access point designed for high-density environments.');

INSERT INTO orders (employee_id, customer_name, order_date, required_date, shipped_date, shipping_address, order_status, total_amount)
VALUES (3, 'Acme Corporation', CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '2 days', '123 Industrial Way, Metropolis', 'Delivered', 5450.00),
       (3, 'Globex Corporation', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', NULL, '456 Innovation Blvd, Techcity', 'Processing', 3600.00),
       (3, 'Stark Industries', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, '789 Avengers Tower, New York', 'Pending', 7500.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
VALUES (1, 1, 2, 2500.00, 0.00),
       (1, 3, 1, 450.00, 0.00),
       (2, 2, 3, 1200.00, 0.05),
       (3, 4, 4, 1800.00, 0.10);

INSERT INTO audit_logs (table_name, operation_type, payload)
VALUES ('departments', 'INSERT', 'Initial seeding of core enterprise departments completed successfully.'),
       ('employees', 'INSERT', 'Seeded initial executive and departmental staff members.'),
       ('products', 'INSERT', 'Loaded hardware catalog items into products table.'),
       ('orders', 'INSERT', 'Generated initial order queue records.');

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_user;

SELECT d.department_name, 
       COUNT(e.employee_id) AS total_employees, 
       AVG(e.salary) AS average_salary, 
       SUM(e.salary) AS total_payroll 
FROM departments d 
LEFT JOIN employees e ON d.department_id = e.department_id 
GROUP BY d.department_name 
ORDER BY total_payroll DESC