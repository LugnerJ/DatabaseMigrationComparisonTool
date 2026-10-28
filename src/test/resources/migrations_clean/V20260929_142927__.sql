DROP VIEW IF EXISTS customer_sales_summary;
DROP VIEW IF EXISTS employee_performance_report;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS api_worker;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    code VARCHAR(10) DEFAULT (UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 5))) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_department_budget CHECK (budget >= 10000.00)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    bonus_percentage NUMERIC(5, 2) DEFAULT 0.05 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    meta_info TEXT,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(id),
    CONSTRAINT chk_employee_salary CHECK (salary > 0.00),
    CONSTRAINT chk_employee_bonus CHECK (bonus_percentage >= 0.00 AND bonus_percentage <= 1.00)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    loyalty_points INT DEFAULT 0 NOT NULL,
    tier VARCHAR(20) DEFAULT 'BRONZE' NOT NULL,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_active TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_customer_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_customer_tier CHECK (tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM'))
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    markup_percent NUMERIC(5, 2) DEFAULT 10.00 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_cost CHECK (cost >= 0.00),
    CONSTRAINT chk_product_markup CHECK (markup_percent >= -100.00)
);

CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT DEFAULT 0 NOT NULL,
    warehouse_location VARCHAR(100) NOT NULL,
    last_restocked TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    safety_stock_level INT DEFAULT 10 NOT NULL,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT chk_inventory_qty CHECK (quantity >= 0),
    CONSTRAINT chk_inventory_safety CHECK (safety_stock_level >= 0)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    vat_rate NUMERIC(4, 2) DEFAULT 19.00 NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(id),
    CONSTRAINT chk_orders_total CHECK (total_amount >= 0.00),
    CONSTRAINT chk_orders_status CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED'))
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT chk_order_items_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_items_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_order_items_discount CHECK (discount_applied >= 0.00 AND discount_applied <= 100.00)
);

ALTER TABLE order_items ADD COLUMN total_calculated_price NUMERIC(12, 2) DEFAULT 0.00 NOT NULL;
ALTER TABLE customers ADD COLUMN notes TEXT;

INSERT INTO departments (name, budget, code) VALUES
('Sales & Marketing', 550000.00, 'SALES'),
('Engineering & IT', 1200000.00, 'ENGIT'),
('Human Resources', 150000.00, 'HUMRE'),
('Customer Support', 250000.00, 'CSUPP'),
('Logistics & Ops', 450000.00, 'LOGOP');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, bonus_percentage, is_active) VALUES
(1, 'Alice', 'Smith', 'alice.smith@corporate.com', '2021-03-15', 75000.00, 0.12, TRUE),
(1, 'Bob', 'Jones', 'bob.jones@corporate.com', '2022-01-10', 62000.00, 0.08, TRUE),
(2, 'Charlie', 'Miller', 'charlie.miller@corporate.com', '2020-06-01', 115000.00, 0.15, TRUE),
(2, 'Diana', 'Davis', 'diana.davis@corporate.com', '2021-11-20', 98000.00, 0.10, TRUE),
(3, 'Evan', 'Garcia', 'evan.garcia@corporate.com', '2019-04-12', 68000.00, 0.05, TRUE),
(4, 'Fiona', 'Martinez', 'fiona.martinez@corporate.com', '2023-02-01', 48000.00, 0.03, TRUE),
(5, 'George', 'Rodriguez', 'george.rodriguez@corporate.com', '2020-10-15', 55000.00, 0.07, TRUE);

INSERT INTO customers (first_name, last_name, email, loyalty_points, tier, registered_at) VALUES
('John', 'Doe', 'john.doe@gmail.com', 150, 'SILVER', '2023-01-15 10:30:00+00'),
('Jane', 'Watson', 'jane.watson@yahoo.com', 450, 'GOLD', '2023-03-22 14:15:00+00'),
('Robert', 'Tables', 'bobby.tables@xkcd.com', 50, 'BRONZE', '2023-05-10 09:00:00+00'),
('Emily', 'Clark', 'emily.clark@outlook.com', 1200, 'PLATINUM', '2022-08-11 16:45:00+00'),
('Michael', 'Jordan', 'mj23@bulls.com', 0, 'BRONZE', '2023-09-01 11:11:00+00');

INSERT INTO products (sku, name, description, price, cost, markup_percent, is_discontinued) VALUES
('PROD-ALFA-01', 'Quantum Widget', 'High-performance processing widget', 299.99, 150.00, 100.00, FALSE),
('PROD-BETA-02', 'Cyber Gadget', 'Eco-friendly smart tracking gadget', 89.99, 45.00, 100.00, FALSE),
('PROD-GAMA-03', 'Mega Tool', 'Heavy-duty industrial grade tool', 450.00, 300.00, 50.00, FALSE),
('PROD-DELT-04', 'Nano Sensor', 'Sub-millimeter precise environmental sensor', 19.99, 5.00, 299.80, FALSE),
('PROD-EPSI-05', 'Legacy Component', 'Discontinued backup power regulator', 120.00, 110.00, 9.09, TRUE);

INSERT INTO inventory (product_id, quantity, warehouse_location, safety_stock_level) VALUES
(1, 150, 'Aisle 3 - Shelf B', 20),
(2, 450, 'Aisle 1 - Shelf A', 50),
(3, 30, 'Aisle 5 - Heavy Rack C', 5),
(4, 2000, 'Aisle 2 - Bin 14', 250),
(5, 0, 'Aisle 9 - Archive Rack', 0);

INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_address, total_amount) VALUES
(1, 1, '2023-11-01 10:00:00+00', 'DELIVERED', '123 Main St, Springfield', 389.98),
(2, 1, '2023-11-02 11:30:00+00', 'DELIVERED', '456 Elm St, Shelbyville', 89.99),
(3, 2, '2023-11-03 14:00:00+00', 'SHIPPED', '789 Oak Ave, Capital City', 450.00),
(4, 2, '2023-11-04 16:15:00+00', 'PROCESSING', '101 Pine Rd, Ogdenville', 1539.94),
(1, 6, '2023-11-05 09:45:00+00', 'PENDING', '123 Main St, Springfield', 19.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_calculated_price) VALUES
(1, 1, 1, 299.99, 0.00, 299.99),
(1, 2, 1, 89.99, 0.00, 89.99),
(2, 2, 1, 89.99, 0.00, 89.99),
(3, 3, 1, 450.00, 0.00, 450.00),
(4, 1, 5, 299.99, 10.00, 1349.95),
(4, 2, 2, 89.99, 5.00, 170.98),
(4, 4, 1, 19.99, 0.00, 19.99),
(5, 4, 1, 19.99, 0.00, 19.99);

CREATE VIEW customer_sales_summary AS
SELECT 
    c.id AS customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    c.tier AS loyalty_tier,
    COUNT(o.id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS gross_spend,
    COALESCE(SUM(o.total_amount * (1.00 - (o.vat_rate / 100.00))), 0.00) AS net_spend,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) > 1000.00 THEN 'HIGH_VAL_CUSTOMER'
        WHEN COALESCE(SUM(o.total_amount), 0.00) BETWEEN 250.00 AND 1000.00 THEN 'MID_VAL_CUSTOMER'
        ELSE 'LOW_VAL_CUSTOMER'
    END AS customer_valuation_segment,
    MAX(o.order_date) AS most_recent_order_date,
    STRING_AGG(DISTINCT p.name, ', ' ORDER BY p.name) AS unique_products_purchased
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.id
GROUP BY c.id, c.first_name, c.last_name, c.email, c.tier;

CREATE VIEW employee_performance_report AS
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.name AS department_name,
    e.salary,
    e.bonus_percentage,
    COUNT(o.id) AS orders_processed,
    COALESCE(SUM(o.total_amount), 0.00) AS total_revenue_generated,
    CASE 
        WHEN COUNT(o.id) = 0 THEN 0.00
        ELSE COALESCE(SUM(o.total_amount), 0.00) / COUNT(o.id)
    END AS average_order_value,
    (e.salary * (1.00 + e.bonus_percentage)) AS basic_annual_cost,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) > (e.salary * (1.00 + e.bonus_percentage)) THEN 'PROFITABLE'
        ELSE 'COST_CENTER'
    END AS return_on_investment_status
FROM employees e
JOIN departments d ON e.department_id = d.id
LEFT JOIN orders o ON e.id = o.employee_id
GROUP BY e.id, e.first_name, e.last_name, d.name, e.salary, e.bonus_percentage;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders, order_items, customers TO api_worker;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin, api_worker;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;