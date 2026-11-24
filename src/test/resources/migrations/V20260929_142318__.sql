DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_admin;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT chk_employee_salary CHECK (salary > 0)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    is_vip BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customer_credit_limit CHECK (credit_limit >= 0)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    lead_time_days INT NOT NULL DEFAULT 7,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_product_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_product_reorder_level CHECK (reorder_level >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pending',
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address TEXT,
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_freight CHECK (freight_cost >= 0.00)
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT chk_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_item_discount CHECK (discount >= 0.00 AND discount <= 1.00)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    employee_id INT NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantity_changed INT NOT NULL,
    remarks TEXT,
    CONSTRAINT fk_inv_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_inv_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    actual_delivery DATE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    CONSTRAINT fk_ship_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT chk_ship_cost CHECK (shipping_cost >= 0.00)
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, budget) VALUES
('Executive Management', 1500000.00 + (100 * 2500)),
('Research & Development', 750000.00 * 1.15),
('Global Sales & Marketing', 450000.00 - 15000.50),
('Supply Chain Logistics', 380000.00 + (50 * 1200)),
('Human Capital Management', 180000.00);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, is_active) VALUES
(1, 'Andrew', 'Hamilton', 'andrew.hamilton@corp-enterprise.com', '+1-555-0100', '2018-05-10', 145000.00, TRUE),
(2, 'Beatrice', 'Kovacs', 'beatrice.kovacs@corp-enterprise.com', '+1-555-0101', '2020-03-15', 98000.00 + (12 * 150.50), TRUE),
(2, 'Carlos', 'Mendoza', 'carlos.mendoza@corp-enterprise.com', '+1-555-0102', '2021-08-01', 89000.00, TRUE),
(3, 'Danielle', 'Soto', 'danielle.soto@corp-enterprise.com', '+1-555-0103', '2019-11-20', 115000.00 - (100 * 50), TRUE),
(4, 'Elijah', 'Patel', 'elijah.patel@corp-enterprise.com', '+1-555-0104', '2022-02-14', 72000.00 + 5000.00, TRUE);

INSERT INTO customers (company_name, contact_name, contact_email, billing_address, shipping_address, credit_limit, is_vip) VALUES
('Apex Solutions Inc', 'Sarah Connor', 'sconnor@apexsol.com', '100 Tech Way, Austin, TX 78701', '100 Tech Way, Austin, TX 78701', 25000.00, TRUE),
('Blue Horizon Logistics', 'Marcus Aurelius', 'maurelius@bluehorizon.com', '500 Ocean Ave, Miami, FL 33101', '500 Ocean Ave, Miami, FL 33101', 12500.00, FALSE),
('Centurion Capital', 'Julia Caesar', 'jcaesar@centurioncap.com', '75 Wall St, New York, NY 10005', '75 Wall St, New York, NY 10005', 50000.00, TRUE);

INSERT INTO products (sku, product_name, description, unit_price, reorder_level, lead_time_days) VALUES
('SKU-ENG-OIL', 'Synthetic Motor Oil 5W-30', 'High performance motor oil designed for maximum wear protection.', 45.99 + (1.25 * 4), 100, 5),
('SKU-OIL-FLT', 'Premium Oil Filter', 'Advanced synthetic fiber filter media with 99% filtration efficiency.', 14.50, 150, 3),
('SKU-SPK-PLG', 'Iridium Spark Plug', 'High efficiency spark plugs with exceptional service life.', 12.99, 300, 10),
('SKU-BRK-PAD', 'Carbon Ceramic Brake Pads', 'Ultimate braking performance and extremely low dust formulation.', 189.99 - 15.00, 50, 12),
('SKU-RAD-TIRE', 'All-Season Radial Passenger Tire', 'Optimized tread design for reliable wet, dry, and light snow traction.', 149.99, 40, 7);

INSERT INTO orders (customer_id, employee_id, order_date, status, freight_cost, ship_name, ship_address, ship_city, ship_postal_code, ship_country) VALUES
(1, 4, CURRENT_TIMESTAMP - INTERVAL '15 days', 'Shipped', 75.50 + 10.00, 'Apex Solutions Inc', '100 Tech Way', 'Austin', '78701', 'USA'),
(2, 5, CURRENT_TIMESTAMP - INTERVAL '10 days', 'Shipped', 45.00, 'Blue Horizon Logistics', '500 Ocean Ave', 'Miami', '33101', 'USA'),
(3, 4, CURRENT_TIMESTAMP - INTERVAL '5 days', 'Pending', 120.00, 'Centurion Capital', '75 Wall St', 'New York', '10005', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 50.99, 20, 0.05),
(1, 2, 14.50, 20, 0.05),
(2, 3, 12.99, 100, 0.10),
(2, 5, 149.99, 8, 0.00),
(3, 4, 174.99, 15, 0.15);

INSERT INTO inventory_logs (product_id, employee_id, quantity_changed, remarks) VALUES
(1, 5, 500, 'Initial restock batch from master distributor'),
(2, 5, 1000, 'Bulk purchase order received from production facility'),
(3, 5, 1500, 'Inbound shipping container contents logged'),
(4, 5, 200, 'Limited supply performance run catalogued'),
(5, 5, 400, 'Standard cargo transport inbound shipment');

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, estimated_delivery, actual_delivery, shipping_cost) VALUES
(1, 'Express Logistics', 'TRK-APX-882910', CAST(CURRENT_TIMESTAMP - INTERVAL '11 days' AS DATE), CAST(CURRENT_TIMESTAMP - INTERVAL '11 days' AS DATE), 85.50),
(2, 'Oceanic Freight', 'TRK-BHL-339281', CAST(CURRENT_TIMESTAMP - INTERVAL '6 days' AS DATE), CAST(CURRENT_TIMESTAMP - INTERVAL '5 days' AS DATE), 45.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE customers ADD COLUMN prefers_newsletter BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN tax_identifier VARCHAR(50);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2) DEFAULT 0.00;

UPDATE departments
SET budget = budget * 1.10
WHERE department_id IN (
    SELECT department_id 
    FROM employees 
    GROUP BY department_id 
    HAVING COUNT(employee_id) >= 2
);

UPDATE products
SET unit_price = unit_price * 1.05
WHERE reorder_level > 100;

INSERT INTO audit_logs (table_name, operation, old_value, new_value) VALUES
('departments', 'UPDATE', 'Original budgets', 'Budgets increased by 10% for highly staffed divisions'),
('products', 'UPDATE', 'Original pricing structure', 'Pricing increased by 5% on high reorder margin products');

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT SELECT ON departments, employees, customers, products, orders, order_items, inventory_logs, shipping_details, audit_logs TO app_reader;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, customers, products, orders, order_items, inventory_logs, shipping_details, audit_logs TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;