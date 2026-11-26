DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 100000, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 400000, 'Building D');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, 2, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('David', 'Wilson', 'david@company.com', 65000, 3, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 120000, 4, 'Finance Manager');
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 3, 150000, 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, manager_id, status) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 50000, 3, 'planned');
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, estimated_hours) VALUES (1, 'Database Setup', 'Initialize the primary DB instance', 1, '2023-02-01', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, estimated_hours) VALUES (1, 'API Design', 'Define endpoints for migration', 2, '2023-03-01', 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline, estimated_hours) VALUES (2, 'Logo Design', 'Create vector assets', 3, '2023-07-01', 80);
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Manager');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN member_id SET DEFAULT nextval('project_members_member_id_seq');
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN budget_allocated TYPE NUMERIC(15, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 1);
ALTER TABLE project_members ALTER COLUMN hours_spent TYPE NUMERIC(10, 1);
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN location TO building_address;
ALTER TABLE employees RENAME TO company_staff;
ALTER TABLE company_staff RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME COLUMN priority_level TO urgency;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE task_list RENAME COLUMN description TO task_details;
ALTER TABLE project_members RENAME TO member_assignments;
ALTER TABLE member_assignments RENAME COLUMN role TO duty_role;
ALTER TABLE company_departments ADD COLUMN region_id INTEGER;
ALTER TABLE company_staff ADD COLUMN entry_level INTEGER;
ALTER TABLE company_projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE task_list ADD COLUMN complexity_score INTEGER;
ALTER TABLE member_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE company_departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE company_staff ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE company_projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE task_list ALTER COLUMN title TYPE VARCHAR(250);
ALTER TABLE member_assignments ALTER COLUMN duty_role TYPE VARCHAR(100);