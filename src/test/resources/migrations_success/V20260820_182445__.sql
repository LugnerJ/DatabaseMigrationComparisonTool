DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS invoice_items CASCADE;
DROP TABLE IF EXISTS invoices CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address VARCHAR(150) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    invoice_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    paid_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'UNPAID',
    subtotal NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_due NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_items (
    invoice_item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(invoice_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action VARCHAR(20) NOT NULL,
    old_data JSON DEFAULT '{}'::json,
    new_data JSON DEFAULT '{}'::json,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

REVOKE ALL ON audit_logs FROM report_user;

INSERT INTO departments (name, code, budget) VALUES 
('Executive Management', 'EXEC', 1500000.00),
('Research and Development', 'RND', 800000.00),
('Sales and Marketing', 'SALES', 600000.00),
('Information Technology', 'IT', 950000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '2015-06-01', 120000.00, 'Chief Executive Officer'),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', '2017-03-15', 95000.00, 'Lead Researcher'),
(3, 'Charlie', 'Brown', 'charlie.brown@example.com', '2019-08-20', 85000.00, 'Sales Director'),
(4, 'Diana', 'Prince', 'diana.prince@example.com', '2021-01-10', 105000.00, 'Systems Architect');

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit) VALUES 
('Acme Corporation', 'John', 'Doe', 'jdoe@acme.com', '555-0100', '123 Main St', 'Metropolis', '10001', 'USA', 50000.00),
('Globex Corporation', 'Jane', 'Smith', 'jsmith@globex.com', '555-0200', '456 High St', 'Gotham', '10002', 'USA', 75000.00),
('Soylent Industries', 'Charlton', 'Heston', 'cheston@soylent.com', '555-0300', '789 Industrial Pkwy', 'Silent Green', '10003', 'USA', 25000.00);

INSERT INTO products (product_name, sku, description, unit_price, units_in_stock, reorder_level) VALUES 
('Enterprise Server X1', 'SRV-X1-001', 'High performance rackmount server', 2499.99, 15, 5),
('Cloud Storage Array 10TB', 'STR-C10-002', 'Scalable storage array', 1299.50, 30, 10),
('Secure Enterprise Router', 'NET-RTR-003', 'Enterprise grade network router', 450.00, 50, 15),
('Managed 24-Port Switch', 'NET-SW-004', 'Layer 3 managed network switch', 350.75, 40, 10);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, status, shipping_address, shipping_city, shipping_postal_code, shipping_country, freight, total_amount) VALUES 
(1, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '7 days', 'PROCESSING', '123 Main St', 'Metropolis', '10001', 'USA', 150.00, 5449.48),
(2, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '10 days', 'PENDING', '456 High St', 'Gotham', '10002', 'USA', 75.00, 1299.50);

INSERT INTO invoices (order_id, invoice_date, due_date, status, subtotal, tax_amount, discount_amount, total_due) VALUES 
(1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '30 days', 'UNPAID', 5299.48, 150.00, 0.00, 5449.48),
(2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '30 days', 'UNPAID', 1224.50, 75.00, 0.00, 1299.50);

INSERT INTO invoice_items (invoice_id, product_id, quantity, unit_price, discount, line_total) VALUES 
(1, 1, 2, 2499.99, 0.00, 4999.98),
(1, 3, 1, 450.00, 0.00, 299.50),
(2, 2, 1, 1299.50, 0.00, 1224.50);

INSERT INTO audit_logs (table_name, record_id, action, new_data) VALUES 
('departments', 1, 'INSERT', '{"name": "Executive Management", "code": "EXEC"}'::json),
('employees', 1, 'INSERT', '{"first_name": "Alice", "last_name": "Smith"}'::json);

ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE customers ALTER COLUMN phone SET DATA TYPE VARCHAR(50);
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'NEW';
ALTER TABLE invoices ALTER COLUMN status SET DEFAULT 'PENDING';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE products ALTER COLUMN discontinued SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN performed_by SET DATA TYPE VARCHAR(150);
ALTER TABLE customers ALTER COLUMN credit_limit SET DEFAULT 1000.00