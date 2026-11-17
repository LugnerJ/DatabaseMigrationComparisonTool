DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT DEFAULT 1,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INT REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'PLANNING'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 3,
    estimated_hours INT,
    completed_at TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id)
);
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 'ENG');
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 'HR');
INSERT INTO employees (first_name, last_name, email, department_code) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 'MKT');
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('Marketing', 'Austin', 300000.00);
INSERT INTO projects (project_name, start_date, lead_employee_id, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'ACTIVE');
INSERT INTO projects (project_name, start_date, lead_employee_id, status) VALUES ('Onboarding Redesign', '2024-02-15', 2, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Refactor Database', 1, 120);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Update Documentation', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Email Template Update', 3, 20);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Project Manager');
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE departments_dept_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_user_app;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(300);