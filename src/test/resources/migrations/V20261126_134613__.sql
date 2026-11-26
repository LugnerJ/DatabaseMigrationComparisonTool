DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_details;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY,
    company_name VARCHAR(200),
    contact_person VARCHAR(100),
    industry VARCHAR(50)
);

CREATE TABLE invoices (
    invoice_id INTEGER PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    issued_date DATE,
    due_date DATE,
    total_amount NUMERIC(15, 2)
);

CREATE TABLE invoice_items (
    item_id INTEGER PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description TEXT,
    quantity INTEGER,
    unit_price NUMERIC(15, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE
);

CREATE TABLE transaction_details (
    transaction_id INTEGER PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    transaction_type VARCHAR(20),
    amount NUMERIC(15, 2),
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE clients ADD COLUMN region VARCHAR(50);
ALTER TABLE clients ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE invoices ADD COLUMN status VARCHAR(20);
ALTER TABLE invoices ADD COLUMN notes TEXT;
ALTER TABLE invoice_items ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE invoice_items ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE transaction_details ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE transaction_details ADD COLUMN bank_reference VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NY01', 'ENG-001', TRUE);
INSERT INTO departments VALUES (2, 'Sales', 250000.00, 'SF02', 'SAL-002', TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 1, '555-0101', 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 2, '555-0102', 4);
INSERT INTO clients VALUES (1, 'Acme Corp', 'Alice', 'Tech', 'North', 'TAX-999');
INSERT INTO invoices VALUES (5001, 1, '2023-10-01', '2023-11-01', 1500.00, 'PENDING', 'None');
INSERT INTO invoice_items VALUES (9001, 5001, 'Consulting', 10, 150.00, 0.05, 'Service');
INSERT INTO project_assignments VALUES (7001, 101, 'Alpha', '2023-01-01', '2023-12-31', 1, TRUE);
INSERT INTO transaction_details VALUES (8001, 5001, 'PAYMENT', 1500.00, CURRENT_TIMESTAMP, 'USD', 'REF-12345');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('employees', 'INSERT', 'admin', 'INFO', '127.0.0.1');

CREATE OR REPLACE FUNCTION update_audit() RETURNS TRIGGER AS $$ 
BEGIN 
    INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) 
    VALUES (TG_TABLE_NAME, TG_OP, 'system', 'INFO', '0.0.0.0'); 
    RETURN NEW; 
END; 
$$ LANGUAGE plpgsql;

INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('departments', 'UPDATE', 'admin', 'WARN', '192.168.1.1');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('clients', 'DELETE', 'admin', 'CRITICAL', '192.168.1.5');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('invoices', 'INSERT', 'admin', 'INFO', '10.0.0.5');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('employees', 'UPDATE', 'admin', 'INFO', '10.0.0.6');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('departments', 'INSERT', 'admin', 'INFO', '192.168.1.1');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('project_assignments', 'INSERT', 'manager', 'INFO', '192.168.1.20');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('invoice_items', 'INSERT', 'manager', 'INFO', '192.168.1.20');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('transaction_details', 'INSERT', 'system', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('employees', 'DELETE', 'admin', 'CRITICAL', '192.168.1.254');
INSERT INTO audit_logs (table_name, action_type, changed_by, severity_level, ip_address) VALUES ('clients', 'UPDATE', 'admin', 'WARN', '192.168.1.5');