DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_updated TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(18, 2)
);

CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    joined_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    role_in_project VARCHAR(100)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN bonus_tier INTEGER;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 2000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 1000000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 78000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (501, 'Security Audit', '2023-06-01', '2023-09-01', 'Planned');

INSERT INTO employee_profiles (profile_id, employee_id, bio, skills) VALUES (1, 101, 'Senior Developer', ARRAY['Java', 'SQL', 'Python']);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills) VALUES (2, 102, 'System Architect', ARRAY['Go', 'Kubernetes', 'AWS']);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills) VALUES (3, 103, 'HR Manager', ARRAY['Compliance', 'Training', 'Recruitment']);

INSERT INTO department_staff (dept_id, employee_id, role_title, joined_date) VALUES (1, 101, 'Developer', '2020-01-15');
INSERT INTO department_staff (dept_id, employee_id, role_title, joined_date) VALUES (1, 102, 'Lead Architect', '2021-03-22');
INSERT INTO department_staff (dept_id, employee_id, role_title, joined_date) VALUES (3, 103, 'Manager', '2019-11-05');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1001, 500, 'Setup Database', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1002, 500, 'Define Schema', 1, 102);

INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, role_in_project) VALUES (500, 101, 50, 'Backend');
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, role_in_project) VALUES (500, 102, 100, 'Architect');