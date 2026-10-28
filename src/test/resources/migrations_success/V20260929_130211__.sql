DROP TABLE IF EXISTS order_details RESTRICT;
DROP TABLE IF EXISTS orders RESTRICT;
DROP TABLE IF EXISTS products RESTRICT;
DROP TABLE IF EXISTS customers RESTRICT;
DROP TABLE IF EXISTS employees RESTRICT;
DROP TABLE IF EXISTS departments RESTRICT;
DROP TABLE IF EXISTS audit_logs RESTRICT;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(50),
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_address VARCHAR(150),
    ship_city VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50)
);

CREATE TABLE order_details (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action VARCHAR(10) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE order_details ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN code VARCHAR(10);

INSERT INTO departments (department_name, budget, code) VALUES
('Executive', 1500000.00, 'EXEC'),
('Sales', 2500000.00, 'SALES'),
('Engineering', 4000000.00, 'ENG'),
('Human Resources', 500000.00, 'HR'),
('Support', 800000.00, 'SUPP');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, manager_id, status)
VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 180000.00, 1, NULL, 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, manager_id, status) VALUES
('Bob', 'Jones', 'bob.jones@company.com', '2021-03-10', 110000.00, 2, 1, 'ACTIVE'),
('Charlie', 'Brown', 'charlie.brown@company.com', '2021-06-01', 125000.00, 3, 1, 'ACTIVE'),
('Diana', 'Prince', 'diana.prince@company.com', '2022-02-15', 90000.00, 4, 1, 'ACTIVE'),
('Evan', 'Wright', 'evan.wright@company.com', '2022-08-20', 75000.00, 5, 1, 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, manager_id, status) VALUES
('Fiona', 'Gallagher', 'fiona.gallagher@company.com', '2023-01-10', 65000.00, 2, 2, 'ACTIVE'),
('George', 'Costanza', 'george.costanza@company.com', '2023-05-12', 70000.00, 2, 2, 'ACTIVE'),
('Hannah', 'Abbott', 'hannah.abbott@company.com', '2022-11-01', 95000.00, 3, 3, 'ACTIVE'),
('Ian', 'Malcolm', 'ian.malcolm@company.com', '2023-03-15', 105000.00, 3, 3, 'ACTIVE');

INSERT INTO customers (company_name, contact_name, contact_email, phone, credit_limit, is_active, notes) VALUES
('Acme Corp', 'John Doe', 'john.doe@acme.com', '555-0100', 50000.00, TRUE, 'Key Enterprise Account'),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', '555-0200', 100000.00, TRUE, 'High growth potential'),
('Initech LLC', 'Peter Gibbons', 'peter@initech.com', '555-0300', 15000.00, TRUE, 'Standard retail client'),
('Umbrella Corp', 'Albert Wesker', 'awesker@umbrella.com', '555-0400', 250000.00, TRUE, 'Requires specialized safety protocols'),
('Hooli Inc', 'Gavin Belson', 'gavin@hooli.com', '555-0500', 120000.00, TRUE, 'Demands executive-level attention');

INSERT INTO products (product_name, sku, description, unit_price, units_in_stock, discontinued) VALUES
('SaaS Enterprise License', 'SAAS-ENT-001', 'Full suite annual recurring license', 1200.00, 9999, FALSE),
('SaaS Professional License', 'SAAS-PRO-002', 'Mid-tier business annual license', 600.00, 9999, FALSE),
('Premium Consulting Day', 'SRV-CON-001', 'Onsite custom software consulting per day', 2500.00, 250, FALSE),
('Basic Support Retainer', 'SRV-SUP-002', 'Monthly 24/7 basic support access package', 350.00, 500, FALSE),
('Hardware Gateway Hub v4', 'HW-GW-V4', 'High-speed secure edge telemetry hub device', 850.00, 45, FALSE);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight, ship_address, ship_city, ship_postal_code, ship_country) VALUES
(1, 2, '2023-10-01 10:00:00', '2023-10-15', '2023-10-05', 'FedEx', 120.50, '123 Industrial Way', 'Metropolis', '10001', 'USA'),
(2, 2, '2023-10-03 14:30:00', '2023-10-17', '2023-10-06', 'DHL', 450.00, '100 Cypress Point', 'Cypress', '94016', 'USA'),
(3, 6, '2023-10-05 09:15:00', '2023-10-20', '2023-10-10', 'UPS', 45.00, '4120 Freemont Ave', 'Austin', '78701', 'USA'),
(4, 7, '2023-10-10 11:00:00', '2023-10-24', '2023-10-12', 'FedEx', 850.00, '666 Raccoon Dr', 'Raccoon City', '40012', 'USA'),
(5, 2, '2023-10-12 16:45:00', '2023-10-26', NULL, NULL, 0.00, '1 Hooli Way', 'Palo Alto', '94301', 'USA'),
(1, 6, '2023-11-01 09:00:00', '2023-11-15', '2023-11-03', 'FedEx', 95.00, '123 Industrial Way', 'Metropolis', '10001', 'USA'),
(2, 7, '2023-11-05 15:00:00', '2023-11-19', '2023-11-08', 'DHL', 380.00, '100 Cypress Point', 'Cypress', '94016', 'USA');

INSERT INTO order_details (order_id, product_id, unit_price, quantity, discount, tracking_number) VALUES
(1, 1, 1200.00, 10, 0.10, 'TRK-FEDEX-99812'),
(1, 4, 350.00, 12, 0.00, 'TRK-FEDEX-99812'),
(2, 1, 1200.00, 50, 0.15, 'TRK-DHL-11029'),
(2, 3, 2500.00, 5, 0.05, 'TRK-DHL-11029'),
(2, 5, 850.00, 20, 0.00, 'TRK-DHL-11029'),
(3, 2, 600.00, 5, 0.00, 'TRK-UPS-00921'),
(4, 1, 1200.00, 100, 0.20, 'TRK-FEDEX-11223'),
(4, 5, 850.00, 10, 0.10, 'TRK-FEDEX-11223'),
(5, 2, 600.00, 25, 0.05, NULL),
(6, 4, 350.00, 24, 0.00, 'TRK-FEDEX-11990'),
(7, 3, 2500.00, 15, 0.10, 'TRK-DHL-77112');

UPDATE employees
SET salary = salary * (
    CASE 
        WHEN employee_id IN (
            SELECT o.employee_id
            FROM orders o
            JOIN order_details od ON o.order_id = od.order_id
            GROUP BY o.employee_id
            HAVING SUM(od.unit_price * od.quantity * (1.0 - od.discount)) > 100000.00
        ) THEN 1.12
        WHEN employee_id IN (
            SELECT o.employee_id
            FROM orders o
            JOIN order_details od ON o.order_id = od.order_id
            GROUP BY o.employee_id
            HAVING SUM(od.unit_price * od.quantity * (1.0 - od.discount)) BETWEEN 30000.00 AND 100000.00
        ) THEN 1.07
        WHEN department_id = (SELECT department_id FROM departments WHERE code = 'ENG') THEN 1.05
        WHEN department_id = (SELECT department_id FROM departments WHERE code = 'SUPP') AND salary < 80000.00 THEN 1.08
        ELSE 1.02
    END
);

INSERT INTO audit_logs (table_name, action, old_values, new_values, changed_by)
WITH regional_sales AS (
    SELECT
        o.order_id,
        o.ship_country,
        o.freight,
        od.unit_price,
        od.quantity,
        od.discount,
        (od.unit_price * od.quantity * (1.0 - od.discount)) AS line_total,
        e.first_name || ' ' || e.last_name AS employee_name,
        d.department_name,
        c.company_name,
        EXTRACT(YEAR FROM o.order_date) AS order_year,
        EXTRACT(MONTH FROM o.order_date) AS order_month
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN employees e ON o.employee_id = e.employee_id
    JOIN departments d ON e.department_id = d.department_id
),
aggregated_sales AS (
    SELECT
        order_year,
        order_month,
        ship_country,
        department_name,
        SUM(line_total) AS total_sales,
        SUM(quantity) AS total_qty,
        AVG(discount) AS avg_discount,
        COUNT(DISTINCT order_id) AS unique_orders,
        RANK() OVER (PARTITION BY order_year, order_month ORDER BY SUM(line_total) DESC) AS rank_in_month
    FROM regional_sales
    GROUP BY order_year, order_month, ship_country, department_name
)
SELECT
    'orders' AS table_name,
    'SUMMARY' AS action,
    'Initial analytics build run' AS old_values,
    '{"year":' || order_year::text || ',"month":' || order_month::text || ',"country":"' || ship_country::text || '","sales":' || total_sales::text || ',"rank":' || rank_in_month::text || ',"qty":' || total_qty::text || '}' AS new_values,
    'SYSTEM_ANALYTICS_PROCESSOR' AS changed_by
FROM aggregated_sales;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;