DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_of_experience INT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', '2022-06-01', 75000.00);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Engineering', 'Building A', 500000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, due_date) VALUES (1001, 100, 'Database Schema Design', 'Define tables and relationships', 1, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, due_date) VALUES (1002, 100, 'API Development', 'Implement REST endpoints', 2, 3, '2023-03-01 17:00:00');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (1, 1, 'Expert in DB design', ARRAY['PostgreSQL', 'SQL', 'Python'], 10);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (2, 2, 'Cloud Architect', ARRAY['AWS', 'Azure', 'Kubernetes'], 12);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_of_experience) VALUES (3, 3, 'Backend Developer', ARRAY['Java', 'Go', 'Docker'], 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_in_industry INT;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_effort_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_effort_hours INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE departments ADD COLUMN manager_email_alias VARCHAR(255);