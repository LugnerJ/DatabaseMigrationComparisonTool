DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO projects (name, dept_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Testing', 3);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN allocated_hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;