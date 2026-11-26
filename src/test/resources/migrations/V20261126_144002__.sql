DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    years_of_experience INTEGER,
    education_level VARCHAR(50),
    notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    client_name VARCHAR(100),
    risk_factor VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE,
    completion_date DATE,
    approver_name VARCHAR(100),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to_id INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    status VARCHAR(50),
    hours_estimated INTEGER,
    hours_actual INTEGER,
    priority VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assignment_start_date DATE,
    assignment_end_date DATE,
    utilization_percentage INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
INSERT INTO departments (department_id, name, budget, location, department_code) VALUES (1, 'Engineering', 5000000, 'New York', 'ENG');
INSERT INTO departments (department_id, name, budget, location, department_code) VALUES (2, 'Human Resources', 1000000, 'London', 'HR');
INSERT INTO employees (employee_id, first_name, last_name, hire_date, department_id, job_title) VALUES (101, 'John', 'Doe', '2020-01-15', 1, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, hire_date, department_id, job_title) VALUES (102, 'Jane', 'Smith', '2019-05-20', 2, 'HR Manager');
INSERT INTO projects (project_id, project_name, department_id, project_lead_id) VALUES (1001, 'Core Migration', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_id, status) VALUES (5001, 1001, 'Setup DB', 101, 'In Progress');