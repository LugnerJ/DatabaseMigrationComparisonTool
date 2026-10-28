DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) CHECK (budget >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary NUMERIC(12, 2) CHECK (salary > 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    status VARCHAR(30) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE,
    quantity_in_stock INT NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    reorder_level INT NOT NULL DEFAULT 10,
    last_restocked_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (department_name, budget) VALUES
('Executive', 1500000.00),
('Research and Development', 850000.00),
('Sales and Marketing', 1200000.00),
('Human Resources', 400000.00),
('Information Technology', 950000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, department_id, salary, is_active) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0101', '2015-06-01', 1, 120000.00, TRUE),
('Jane', 'Smith', 'jane.smith@company.com', '555-0102', '2016-08-15', 2, 95000.00, TRUE),
('Alice', 'Johnson', 'alice.johnson@company.com', '555-0103', '2018-03-20', 3, 85000.00, TRUE),
('Bob', 'Williams', 'bob.williams@company.com', '555-0104', '2019-11-10', 4, 75000.00, TRUE),
('Charlie', 'Brown', 'charlie.brown@company.com', '555-0105', '2021-01-11', 5, 110000.00, TRUE);

INSERT INTO customers (company_name, contact_name, email, country, postal_code, credit_limit) VALUES
('Alpha Corp', 'George Alpha', 'george@alphacorp.com', 'USA', '90210', 25000.00),
('Beta LLC', 'Susan Beta', 'susan@betallc.com', 'Canada', 'M5V 2H1', 15000.00),
('Gamma Inc', 'David Gamma', 'david@gammainc.com', 'UK', 'SW1A 1AA', 30000.00),
('Delta SA', 'Maria Delta', 'maria@deltasa.fr', 'France', '75001', 12000.00),
('Epsilon Ltd', 'Ken Epsilon', 'ken@epsilonltd.jp', 'Japan', '100-0001', 50000.00);

INSERT INTO products (product_name, sku, unit_price, discontinued, description) VALUES
('Enterprise Server X100', 'SRV-X100-01', 2500.00, FALSE, 'High performance enterprise server with dual processors'),
('Cloud Router Pro', 'NET-CRP-02', 450.00, FALSE, 'Advanced enterprise routing and firewall appliance'),
('Ergonomic Office Chair', 'FUR-EOC-03', 300.00, FALSE, 'Fully adjustable ergonomic chair for office workers'),
('Standing Desk Frame', 'FUR-SDF-04', 600.00, FALSE, 'Motorized dual-motor standing desk frame'),
('UltraWide Monitor 38', 'TEC-UWM-05', 950.00, FALSE, '38-inch curved ultra-wide display monitor');

INSERT INTO inventory (product_id, quantity_in_stock, reorder_level, last_restocked_date) VALUES
(1, 45, 10, '2023-01-15 08:00:00'),
(2, 120, 25, '2023-02-10 09:30:00'),
(3, 80, 15, '2023-03-05 10:15:00'),
(4, 35, 10, '2023-01-20 11:45:00'),
(5, 60, 20, '2023-04-01 14:00:00');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, freight, status) VALUES
(1, 3, '2023-05-01 10:00:00', '2023-05-10 00:00:00', '2023-05-03 15:30:00', 150.50, 'Completed'),
(2, 3, '2023-05-02 11:15:00', '2023-05-12 00:00:00', '2023-05-04 16:00:00', 85.00, 'Completed'),
(3, 3, '2023-05-05 14:20:00', '2023-05-15 00:00:00', NULL, 200.00, 'Processing'),
(4, 3, '2023-05-06 09:45:00', '2023-05-16 00:00:00', NULL, 45.20, 'Pending'),
(5, 3, '2023-05-07 16:30:00', '2023-05-17 00:00:00', '2023-05-09 10:00:00', 310.00, 'Completed');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 2500.00, 2, 0.05),
(1, 3, 300.00, 5, 0.00),
(2, 2, 450.00, 4, 0.10),
(3, 5, 950.00, 3, 0.00),
(4, 4, 600.00, 1, 0.00),
(5, 1, 2500.00, 1, 0.15),
(5, 2, 450.00, 2, 0.05);

ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(6, 2) DEFAULT 1.00;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_employees_department_id ON employees(department_id);

INSERT INTO audit_logs (table_name, operation, details) 
VALUES ('migration_admin', 'MIGRATION_COMPLETE', 'Successfully executed complex migration script spanning over 100 lines.')