DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_role;
DROP ROLE IF EXISTS alice_dev;
DROP ROLE IF EXISTS bob_manager;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    floor_number INTEGER NOT NULL,
    building_code VARCHAR(10) NOT NULL,
    max_capacity INTEGER NOT NULL,
    is_open BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    manager_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    employment_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(200),
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    task_complexity VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE dev_role;

CREATE USER alice_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;

GRANT dev_role TO alice_dev;
GRANT manager_role TO bob_manager;

INSERT INTO office_locations (office_name, floor_number, building_code, max_capacity) VALUES ('HQ', 1, 'B01', 50);
INSERT INTO office_locations (office_name, floor_number, building_code, max_capacity) VALUES ('Branch', 2, 'B02', 30);
INSERT INTO departments (dept_name, office_id, budget, manager_email) VALUES ('Engineering', 1, 500000.00, 'mgr1@example.com');
INSERT INTO departments (dept_name, office_id, budget, manager_email) VALUES ('HR', 2, 100000.00, 'mgr2@example.com');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, employment_status) VALUES ('Alice', 'Dev', 'alice@example.com', '2023-01-01', 1, 90000, 'Developer', 'Full-Time');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, employment_status) VALUES ('Bob', 'Manager', 'bob@example.com', '2022-06-01', 1, 120000, 'Engineering Manager', 'Full-Time');
INSERT INTO projects (project_name, start_date, end_date, priority_level, dept_id, client_name, is_urgent) VALUES ('Migration Alpha', '2024-01-01', '2024-12-31', 1, 1, 'Global Corp', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, due_date, is_completed, task_complexity) VALUES (1, 'Setup DB', 1, 40, '2024-02-01', FALSE, 'High');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, due_date, is_completed, task_complexity) VALUES (1, 'Review Schema', 2, 10, '2024-02-15', FALSE, 'Medium');
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated, start_date, is_primary_assignment) VALUES (1, 1, 'Lead Dev', 100, '2024-01-01', TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, hours_allocated, start_date, is_primary_assignment) VALUES (2, 1, 'Supervisor', 50, '2024-01-01', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN street_address VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN city VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN comment_field TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;