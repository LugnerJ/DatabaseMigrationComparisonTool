DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS accountant;
DROP ROLE IF EXISTS manager;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100),
    address VARCHAR(255),
    tax_id VARCHAR(50)
);
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    project_id INTEGER REFERENCES projects(project_id),
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount NUMERIC(15, 2),
    status VARCHAR(20)
);
CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description TEXT,
    quantity INTEGER DEFAULT 1,
    unit_price NUMERIC(12, 2),
    subtotal NUMERIC(15, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    table_affected VARCHAR(50),
    affected_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE accountant WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON invoices TO accountant;
GRANT SELECT, INSERT, UPDATE ON invoice_items TO accountant;
GRANT SELECT, INSERT, UPDATE ON clients TO accountant;
GRANT SELECT ON departments TO accountant;
GRANT SELECT ON employees TO accountant;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager;
GRANT SELECT ON invoices TO manager;
INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, location) VALUES ('Finance', 'Building B');
INSERT INTO departments (name, location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (name, location) VALUES ('Operations', 'Building A');
INSERT INTO departments (name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', 78000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana.p@corp.com', 88000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Edward', 'Norton', 'ed.n@corp.com', 75000.00);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Infrastructure Update', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Global Marketing', 120000.00, '2023-03-15', 4);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Cloud Migration', 250000.00, '2023-06-01', 2);
INSERT INTO clients (client_name, contact_email, address) VALUES ('Alpha Tech', 'contact@alphatech.com', '123 Silicon Alley');
INSERT INTO clients (client_name, contact_email, address) VALUES ('Beta Solutions', 'info@betasol.com', '456 Logic Lane');
INSERT INTO clients (client_name, contact_email, address) VALUES ('Gamma Corp', 'admin@gammacorp.com', '789 Vector Blvd');
INSERT INTO invoices (client_id, project_id, issue_date, due_date, total_amount, status) VALUES (1, 1, '2023-02-01', '2023-03-01', 5000.00, 'PAID');
INSERT INTO invoices (client_id, project_id, issue_date, due_date, total_amount, status) VALUES (2, 3, '2023-07-01', '2023-08-01', 15000.00, 'PENDING');
INSERT INTO invoice_items (invoice_id, description, quantity, unit_price, subtotal) VALUES (1, 'Server Rack', 2, 2000.00, 4000.00);
INSERT INTO invoice_items (invoice_id, description, quantity, unit_price, subtotal) VALUES (1, 'Cabling', 1, 1000.00, 1000.00);
INSERT INTO invoice_items (invoice_id, description, quantity, unit_price, subtotal) VALUES (2, 'Consulting Hours', 10, 1500.00, 15000.00);
INSERT INTO audit_logs (event_name, table_affected, affected_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_name, table_affected, affected_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_name, table_affected, affected_id, performed_by) VALUES ('INSERT', 'invoices', 1, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE clients ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE invoice_items ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);