DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    ssn_hash VARCHAR(512),
    address VARCHAR(512),
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (1, 'Engineering', 5000000.00, 'New York', 'ENG-01');
INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (2, 'Human Resources', 1000000.00, 'San Francisco', 'HR-01');
INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (3, 'Marketing', 2500000.00, 'Chicago', 'MKT-01');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, active) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Quincy', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, active) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 92000, 'Marie', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, active) VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', 1, '2022-06-10', 78000, 'James', TRUE);

INSERT INTO projects (project_id, title, description, start_date, end_date, status, priority_level) VALUES (1001, 'Migration V1', 'Database migration project', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, title, description, start_date, end_date, status, priority_level) VALUES (1002, 'AI Integration', 'Implementing LLMs', '2024-02-01', '2025-02-01', 'PLANNED', 2);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (1, 1001, 'Architecture Design', '2023-03-31', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed) VALUES (2, 1001, 'Data Validation', '2023-06-30', FALSE);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1, 101, 1001, 'Lead Architect', 40);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (2, 103, 1001, 'Backend Developer', 30);

INSERT INTO employee_details (detail_id, employee_id, ssn_hash, address, emergency_contact, birth_date) VALUES (501, 101, 'a1b2c3d4e5f6', '123 Pine St, NY', 'Sarah Doe', '1985-05-12');
INSERT INTO employee_details (detail_id, employee_id, ssn_hash, address, emergency_contact, birth_date) VALUES (502, 102, 'f6e5d4c3b2a1', '456 Oak St, SF', 'Mike Smith', '1990-08-22');
INSERT INTO employee_details (detail_id, employee_id, ssn_hash, address, emergency_contact, birth_date) VALUES (503, 103, '0a1b2c3d4e5f', '789 Maple St, CHI', 'Alice Brown', '1992-11-03');

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);

UPDATE employees SET status_code = 1 WHERE active = TRUE;
UPDATE projects SET manager_id = 101 WHERE project_id = 1001;
UPDATE projects SET budget_estimate = 500000.00 WHERE project_id = 1001;
UPDATE departments SET tax_id = 'TAX-99-001' WHERE department_id = 1;
UPDATE departments SET tax_id = 'TAX-99-002' WHERE department_id = 2;
UPDATE departments SET tax_id = 'TAX-99-003' WHERE department_id = 3;

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;

UPDATE projects SET phase = 'DEVELOPMENT' WHERE project_id = 1001;
UPDATE projects SET phase = 'PLANNING' WHERE project_id = 1002;
UPDATE project_milestones SET weight = 10 WHERE milestone_id = 1;
UPDATE project_milestones SET weight = 20 WHERE milestone_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);

CREATE TABLE legacy_systems (
    system_id INTEGER PRIMARY KEY,
    system_name VARCHAR(100),
    deprecate_date DATE,
    replacement_id INTEGER
);

INSERT INTO audit_log (table_name, operation_type, username) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation_type, username) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO legacy_systems (system_id, system_name, deprecate_date) VALUES (1, 'Mainframe-V1', '2025-12-31');

ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE;
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);

UPDATE employees SET remote_worker = TRUE WHERE employee_id = 101;
UPDATE projects SET priority_label = 'HIGH' WHERE project_id = 1001;
UPDATE projects SET priority_label = 'MEDIUM' WHERE project_id = 1002;

GRANT ALL PRIVILEGES ON audit_log TO manager_user;
GRANT SELECT ON legacy_systems TO analyst_user;

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_enabled BOOLEAN
);

INSERT INTO system_config VALUES ('API_ENDPOINT', 'https://api.corp.com', TRUE);
INSERT INTO system_config VALUES ('CACHE_TTL', '3600', TRUE);

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN secondary_address VARCHAR(512);
ALTER TABLE project_milestones ADD COLUMN description TEXT;

UPDATE departments SET office_building = 'Building A' WHERE department_id = 1;
UPDATE departments SET office_building = 'Building B' WHERE department_id = 2;
UPDATE departments SET office_building = 'Building C' WHERE department_id = 3;

UPDATE projects SET client_name = 'Internal' WHERE project_id = 1001;
UPDATE projects SET client_name = 'External_Partner' WHERE project_id = 1002;

COMMIT;