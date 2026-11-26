DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_generator;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    notes TEXT
);

CREATE TABLE employee_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assignment_start TIMESTAMP WITH TIME ZONE,
    assignment_end TIMESTAMP WITH TIME ZONE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO service_app_user;

GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT ON employee_assignments TO report_generator;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, 95000);

INSERT INTO projects (project_code, title, priority_level) VALUES ('PRJ-001', 'Cloud Migration', 1);
INSERT INTO projects (project_code, title, priority_level) VALUES ('PRJ-002', 'Data Warehouse', 2);
INSERT INTO projects (project_code, title, priority_level) VALUES ('PRJ-003', 'Security Audit', 1);
INSERT INTO projects (project_code, title, priority_level) VALUES ('PRJ-004', 'Frontend Redesign', 3);
INSERT INTO projects (project_code, title, priority_level) VALUES ('PRJ-005', 'Mobile API', 2);

INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Initial Analysis', 20, 1);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 40, 2);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_to) VALUES (2, 'ETL Pipeline', 60, 5);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_to) VALUES (3, 'Log Rotation', 15, 1);
INSERT INTO project_tasks (project_id, title, estimated_hours, assigned_to) VALUES (4, 'UI Mockups', 30, 4);

INSERT INTO employee_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO employee_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Architect');
INSERT INTO employee_assignments (employee_id, project_id, role_description) VALUES (5, 2, 'Data Analyst');
INSERT INTO employee_assignments (employee_id, project_id, role_description) VALUES (1, 3, 'Security Specialist');
INSERT INTO employee_assignments (employee_id, project_id, role_description) VALUES (4, 4, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employee_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employee_assignments ADD COLUMN bonus_amount NUMERIC(10, 2);
ALTER TABLE employee_assignments ADD COLUMN reporting_manager INTEGER REFERENCES employees(id);
ALTER TABLE employee_assignments ADD COLUMN project_clearance_level INTEGER;