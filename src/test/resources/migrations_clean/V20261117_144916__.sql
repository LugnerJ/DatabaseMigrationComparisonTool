DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS support_tickets;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employee_records (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_records(id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE,
    asset_type VARCHAR(100),
    purchase_cost NUMERIC(10, 2),
    assigned_to_emp_id INTEGER REFERENCES employee_records(id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    phone_number VARCHAR(20),
    contact_email VARCHAR(255),
    last_contact_date DATE
);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    issue_summary TEXT,
    severity_level INTEGER,
    status_code VARCHAR(20),
    assigned_technician VARCHAR(100)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT ON employee_records TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employee_records TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON client_contacts TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_description TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE company_assets ADD COLUMN maintenance_date DATE;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN is_enabled BOOLEAN;
ALTER TABLE client_contacts ADD COLUMN region VARCHAR(50);
ALTER TABLE support_tickets ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SUP');

INSERT INTO employee_records (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employee_records (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');

INSERT INTO system_configurations (config_key, config_value, is_enabled) VALUES ('MAX_RETRIES', '5', TRUE);
INSERT INTO system_configurations (config_key, config_value, is_enabled) VALUES ('TIMEOUT_SECONDS', '30', TRUE);
INSERT INTO system_configurations (config_key, config_value, is_enabled) VALUES ('DEBUG_MODE', 'FALSE', FALSE);

INSERT INTO client_contacts (client_name, region) VALUES ('Acme Corp', 'North America');
INSERT INTO client_contacts (client_name, region) VALUES ('Globex', 'Europe');

INSERT INTO support_tickets (issue_summary, severity_level, status_code) VALUES ('Database lag', 3, 'OPEN');
INSERT INTO support_tickets (issue_summary, severity_level, status_code) VALUES ('Login failed', 1, 'CLOSED');