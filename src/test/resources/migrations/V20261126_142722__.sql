DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    biography TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_experience INTEGER,
    last_review_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20),
    total_estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority_level INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_manager;

INSERT INTO departments (dept_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 1001);
INSERT INTO departments (dept_name, location_city, budget_code) VALUES ('Marketing', 'Paris', 2002);
INSERT INTO departments (dept_name, location_city, budget_code) VALUES ('Human Resources', 'London', 3003);
INSERT INTO departments (dept_name, location_city, budget_code) VALUES ('Operations', 'Madrid', 4004);
INSERT INTO departments (dept_name, location_city, budget_code) VALUES ('Legal', 'Dublin', 5005);

INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Diana', 'Evans', 'diana.e@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Edward', 'Franklin', 'edward.f@corp.com', 3);

INSERT INTO projects (project_name, start_date, project_status, total_estimated_hours) VALUES ('Cloud Migration', '2023-01-01', 'ACTIVE', 500);
INSERT INTO projects (project_name, start_date, project_status, total_estimated_hours) VALUES ('Website Redesign', '2023-02-15', 'PLANNED', 300);
INSERT INTO projects (project_name, start_date, project_status, total_estimated_hours) VALUES ('Security Audit', '2023-03-10', 'COMPLETED', 150);

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (1, 1, 'Architecture Review', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (1, 2, 'Database Schema Migration', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (2, 3, 'Frontend UI Design', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (2, 4, 'User Flow Analysis', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (3, 5, 'Compliance Reporting', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_director VARCHAR(100);

UPDATE employees SET remote_work_status = TRUE WHERE dept_id = 1;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Inc' WHERE project_id = 2;
UPDATE projects SET client_name = 'Gamma Ltd' WHERE project_id = 3;
UPDATE employee_profiles SET internal_rank = 1 WHERE emp_id = 1;
UPDATE employee_profiles SET internal_rank = 2 WHERE emp_id = 2;
UPDATE employee_profiles SET internal_rank = 3 WHERE emp_id = 3;
UPDATE project_tasks SET estimated_cost = 1500.50 WHERE task_id = 1;
UPDATE project_tasks SET estimated_cost = 2500.00 WHERE task_id = 2;
UPDATE project_tasks SET estimated_cost = 3000.75 WHERE task_id = 3;
UPDATE project_tasks SET estimated_cost = 1200.00 WHERE task_id = 4;
UPDATE project_tasks SET estimated_cost = 4500.25 WHERE task_id = 5;

INSERT INTO employee_profiles (emp_id, biography, years_experience) VALUES (1, 'Lead Architect with 10 years experience', 10);
INSERT INTO employee_profiles (emp_id, biography, years_experience) VALUES (2, 'Database specialist', 5);
INSERT INTO employee_profiles (emp_id, biography, years_experience) VALUES (3, 'Creative Director', 8);
INSERT INTO employee_profiles (emp_id, biography, years_experience) VALUES (4, 'UX Research expert', 4);
INSERT INTO employee_profiles (emp_id, biography, years_experience) VALUES (5, 'HR Consultant', 12);