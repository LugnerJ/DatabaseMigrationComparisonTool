DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_app;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE db_user_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER DEFAULT 1
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    emergency_contact VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO db_user_app;

INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC-01', 5000000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'LAX-02', 2000000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Finance', 'CHI-03', 3500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('HR', 'LON-04', 1000000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Sales', 'SFO-05', 4000000.00);

INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Smith', 'alice@company.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'Johnson', 'bob@company.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Davis', 'charlie@company.com');

INSERT INTO projects (project_name, dept_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Q4 Campaign', 2, 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Setup Database Cluster', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Refactor API', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (2, 'Design Banners', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN primary_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);