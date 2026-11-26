DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS readonly_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code VARCHAR(10),
    max_capacity INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

INSERT INTO office_locations (location_id, location_name, country_code, max_capacity, is_active) VALUES (1, 'New York HQ', 'US', 500, TRUE);
INSERT INTO office_locations (location_id, location_name, country_code, max_capacity, is_active) VALUES (2, 'London Office', 'UK', 250, TRUE);
INSERT INTO office_locations (location_id, location_name, country_code, max_capacity, is_active) VALUES (3, 'Berlin Branch', 'DE', 150, TRUE);

INSERT INTO departments (dept_id, dept_name, location_id, budget_code) VALUES (10, 'Engineering', 1, 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location_id, budget_code) VALUES (20, 'Human Resources', 2, 'HR-002');
INSERT INTO departments (dept_id, dept_name, location_id, budget_code) VALUES (30, 'Sales', 3, 'SAL-003');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1001, 'Alice', 'Smith', 'alice.smith@corp.com', 10, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1002, 'Bob', 'Jones', 'bob.jones@corp.com', 10, '2021-03-22', 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1003, 'Charlie', 'Brown', 'charlie.b@corp.com', 20, '2019-11-05', 70000, 'HR Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (500, 'Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Mobile App Refresh', '2024-06-01', '2025-06-01', 2);

INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (500, 1001, 'Tech Lead', '2024-01-05');
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (500, 1002, 'Backend Dev', '2024-01-05');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, status_code) VALUES (500, 'Database Setup', 40, 35, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, status_code) VALUES (500, 'API Development', 120, 0, 'IN_PROGRESS');

INSERT INTO project_assignments (task_id, emp_id) VALUES (1, 1001);
INSERT INTO project_assignments (task_id, emp_id) VALUES (2, 1002);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER;
ALTER TABLE office_locations ADD COLUMN street_address VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;