DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS billing_service;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100)
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) UNIQUE NOT NULL,
    address TEXT,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE invoices (
    id SERIAL PRIMARY KEY,
    invoice_number VARCHAR(100) UNIQUE NOT NULL,
    customer_id INTEGER REFERENCES customers(id),
    billing_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE invoice_items (
    id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    line_total NUMERIC(15, 2)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER billing_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO billing_service;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_items TO billing_service;
GRANT SELECT ON TABLE customers TO billing_service;
GRANT SELECT ON TABLE products TO billing_service;
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN001');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS002');
INSERT INTO products (sku, name, price, stock_quantity, category) VALUES ('P001', 'Widget A', 10.50, 100, 'Basic');
INSERT INTO products (sku, name, price, stock_quantity, category) VALUES ('P002', 'Widget B', 25.00, 50, 'Basic');
INSERT INTO products (sku, name, price, stock_quantity, category) VALUES ('P003', 'Premium Gadget', 150.00, 10, 'Premium');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 55000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 62000.00);
INSERT INTO customers (full_name, contact_email, address) VALUES ('Alpha Co', 'contact@alpha.com', '123 Tech Lane');
INSERT INTO customers (full_name, contact_email, address) VALUES ('Beta Inc', 'info@beta.io', '456 Market St');
INSERT INTO invoices (invoice_number, customer_id, total_amount, status) VALUES ('INV-2023-001', 1, 150.50, 'paid');
INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 10, 10.50, 105.00);
INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price, line_total) VALUES (1, 2, 2, 25.00, 50.00);
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('invoices', 'INSERT', 'billing_service');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE invoices ADD COLUMN notes TEXT;
UPDATE products SET description = 'Highly durable widget' WHERE sku = 'P001';
UPDATE products SET description = 'Standard widget' WHERE sku = 'P002';
UPDATE products SET description = 'Advanced AI-powered gadget' WHERE sku = 'P003';
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'UPDATE', 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('products', 'UPDATE', 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('invoices', 'UPDATE', 'billing_service');
SELECT count(*) FROM employees;
SELECT sum(total_amount) FROM invoices;
SELECT avg(price) FROM products WHERE category = 'Basic';
SELECT * FROM departments WHERE code LIKE 'FIN%';
SELECT * FROM customers ORDER BY registration_date DESC;
SELECT id, sku, price * stock_quantity AS total_inventory_value FROM products;
SELECT e.first_name, e.last_name, d.name AS dept_name FROM employees e JOIN departments d ON e.department_id = d.id;
SELECT i.invoice_number, c.full_name FROM invoices i LEFT JOIN customers c ON i.customer_id = c.id;
SELECT p.name, sum(ii.quantity) AS total_sold FROM invoice_items ii JOIN products p ON ii.product_id = p.id GROUP BY p.name;
CREATE TABLE temp_inventory_backup AS SELECT * FROM products;
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('inventory_backup', 'CREATE', 'maintenance_script');
ALTER TABLE customers ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE products ALTER COLUMN name SET NOT NULL;
ALTER TABLE invoices ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN changed_by SET NOT NULL;
ALTER TABLE invoice_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE invoice_items ALTER COLUMN unit_price SET NOT NULL;
ALTER TABLE invoice_items ALTER COLUMN line_total SET NOT NULL;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE customers ADD COLUMN website VARCHAR(255);
ALTER TABLE invoices ADD COLUMN due_date DATE;
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE invoices ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE products ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE customers ADD COLUMN notes TEXT;
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity) VALUES ('system_metadata', 'UPDATE', 'admin', 'INFO');