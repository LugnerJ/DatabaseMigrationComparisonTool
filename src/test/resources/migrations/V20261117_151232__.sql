DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supplier_contracts;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS feedback_submissions;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    table_name VARCHAR(100)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    quantity INTEGER DEFAULT 0,
    unit_price NUMERIC(15, 2),
    last_updated TIMESTAMP
);

CREATE TABLE supplier_contracts (
    contract_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    signed_date DATE,
    expiration_date DATE,
    contract_value NUMERIC(15, 2)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(50),
    notes TEXT
);

CREATE TABLE feedback_submissions (
    feedback_id SERIAL PRIMARY KEY,
    submitted_by VARCHAR(255),
    feedback_text TEXT,
    rating INTEGER,
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE inventory_items ADD COLUMN category VARCHAR(100);
ALTER TABLE supplier_contracts ADD COLUMN is_renewable BOOLEAN;
ALTER TABLE client_contacts ADD COLUMN region VARCHAR(50);
ALTER TABLE feedback_submissions ADD COLUMN is_processed BOOLEAN DEFAULT FALSE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, office_location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (name, office_location) VALUES ('Sales', 'Building C');
INSERT INTO departments (name, office_location) VALUES ('Marketing', 'Building D');
INSERT INTO departments (name, office_location) VALUES ('Operations', 'Building E');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 82000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'ajohnson@corp.com', 91000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bbrown@corp.com', 68000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 72000);

INSERT INTO projects (title, budget, project_status) VALUES ('Cloud Migration', 500000.00, 'In Progress');
INSERT INTO projects (title, budget, project_status) VALUES ('Data Analytics', 250000.00, 'Planning');
INSERT INTO projects (title, budget, project_status) VALUES ('Security Audit', 150000.00, 'Completed');
INSERT INTO projects (title, budget, project_status) VALUES ('Website Redesign', 300000.00, 'In Progress');
INSERT INTO projects (title, budget, project_status) VALUES ('ERP Implementation', 1000000.00, 'Planning');

INSERT INTO inventory_items (item_name, quantity, unit_price, category) VALUES ('Laptop', 50, 1200.00, 'Hardware');
INSERT INTO inventory_items (item_name, quantity, unit_price, category) VALUES ('Monitor', 100, 300.00, 'Hardware');
INSERT INTO inventory_items (item_name, quantity, unit_price, category) VALUES ('Keyboard', 200, 50.00, 'Hardware');
INSERT INTO inventory_items (item_name, quantity, unit_price, category) VALUES ('Mouse', 200, 25.00, 'Hardware');
INSERT INTO inventory_items (item_name, quantity, unit_price, category) VALUES ('Desk Chair', 30, 400.00, 'Furniture');

INSERT INTO client_contacts (client_name, contact_email, region) VALUES ('Acme Corp', 'contact@acme.com', 'North America');
INSERT INTO client_contacts (client_name, contact_email, region) VALUES ('Globex', 'info@globex.com', 'Europe');
INSERT INTO client_contacts (client_name, contact_email, region) VALUES ('Soylent Corp', 'sales@soylent.com', 'Asia');
INSERT INTO client_contacts (client_name, contact_email, region) VALUES ('Initech', 'support@initech.com', 'North America');
INSERT INTO client_contacts (client_name, contact_email, region) VALUES ('Umbrella Corp', 'admin@umbrella.com', 'Europe');