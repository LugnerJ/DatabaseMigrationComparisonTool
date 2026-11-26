DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    salary_level INTEGER DEFAULT 1,
    performance_rating INTEGER DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level VARCHAR(20) DEFAULT 'MEDIUM',
    project_phase VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_title VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employee_details TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON audit_logs TO data_analyst_user;

INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'BLD-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Human Resources', 'BLD-02', 150000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'BLD-03', 250000.00);

INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@company.com', '2019-11-10', 2);

INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Cloud Migration', 1, 'HIGH');
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Employee Portal Upgrade', 2, 'MEDIUM');

INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to) VALUES (1, 'Setup cloud architecture', 40, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to) VALUES (1, 'Migrate databases', 80, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to) VALUES (2, 'Design UI', 20, 1);

INSERT INTO project_assignments (project_id, emp_id, role_title, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, emp_id, role_title, allocation_percentage) VALUES (1, 2, 'Database Admin', 100);
INSERT INTO project_assignments (project_id, emp_id, role_title, allocation_percentage) VALUES (2, 1, 'Project Manager', 50);

ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET internal_code = 'PROJ-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE project_id = 2;
UPDATE departments SET division_name = 'Technology' WHERE dept_id = 1;
UPDATE departments SET division_name = 'Corporate' WHERE dept_id = 2;
UPDATE departments SET division_name = 'Marketing' WHERE dept_id = 3;

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('INSERT', 'projects', 1, 'system_admin', 'LOW');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('INSERT', 'projects', 2, 'system_admin', 'LOW');