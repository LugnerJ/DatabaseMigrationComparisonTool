DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS auditor_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country VARCHAR(100),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    region VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    head_count_limit INTEGER,
    office_code VARCHAR(50),
    cost_center VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(150),
    manager_id INTEGER,
    is_contractor BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    personal_email VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    termination_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    role_description TEXT,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    reviewer_emp_id INTEGER REFERENCES employees(emp_id),
    score INTEGER,
    feedback_notes TEXT,
    development_plan TEXT,
    is_promotion_recommended BOOLEAN
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    item_name VARCHAR(255),
    quantity INTEGER,
    acquisition_date DATE,
    depreciation_rate NUMERIC(5, 2),
    is_critical BOOLEAN,
    last_maintenance_date DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_level VARCHAR(50),
    source_module VARCHAR(100),
    description TEXT,
    user_context VARCHAR(100),
    affected_table VARCHAR(100),
    is_resolved BOOLEAN
);

CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON locations TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
GRANT SELECT ON employee_performance TO auditor_user;
GRANT SELECT ON department_resources TO auditor_user;
GRANT SELECT ON system_logs TO auditor_user;

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO analyst_user;

ALTER TABLE locations ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO locations (name, country, region) VALUES ('New York HQ', 'USA', 'North America');
INSERT INTO locations (name, country, region) VALUES ('London Office', 'UK', 'Europe');
INSERT INTO locations (name, country, region) VALUES ('Tokyo Hub', 'Japan', 'Asia');

INSERT INTO departments (name, location_id, budget, cost_center) VALUES ('Engineering', 1, 5000000.00, 'CC-ENG-001');
INSERT INTO departments (name, location_id, budget, cost_center) VALUES ('Human Resources', 1, 1200000.00, 'CC-HR-002');
INSERT INTO departments (name, location_id, budget, cost_center) VALUES ('Sales', 2, 3000000.00, 'CC-SLS-003');

INSERT INTO employees (first_name, last_name, email, job_title, dept_id) VALUES ('Alice', 'Smith', 'asmith@corp.com', 'Manager', 1);
INSERT INTO employees (first_name, last_name, email, job_title, dept_id) VALUES ('Bob', 'Johnson', 'bjohnson@corp.com', 'Developer', 1);
INSERT INTO employees (first_name, last_name, email, job_title, dept_id) VALUES ('Charlie', 'Brown', 'cbrown@corp.com', 'HR Lead', 2);

INSERT INTO system_logs (event_level, source_module, description) VALUES ('INFO', 'MIGRATION', 'Initial database schema setup completed.');
INSERT INTO system_logs (event_level, source_module, description) VALUES ('INFO', 'MIGRATION', 'User permissions applied successfully.');
INSERT INTO system_logs (event_level, source_module, description) VALUES ('INFO', 'MIGRATION', 'Default data populated for locations and departments.');
INSERT INTO system_logs (event_level, source_module, description) VALUES ('INFO', 'MIGRATION', 'System tables and constraints verified.');