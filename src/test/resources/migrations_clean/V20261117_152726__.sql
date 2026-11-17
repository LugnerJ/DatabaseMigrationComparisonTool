DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_code TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id),
    job_title TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    client_name TEXT,
    priority INT,
    department_id INT REFERENCES departments(department_id),
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    status TEXT,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'US-NY-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Marketing', 'US-CA-02', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 75000.00, 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, start_date, status, department_id, budget_allocated) VALUES (1001, 'Cloud Migration', '2023-06-01', 'In Progress', 1, 100000.00);
INSERT INTO tasks (task_id, project_id, title, assigned_to, status, estimated_hours) VALUES (5001, 1001, 'Setup AWS environment', 101, 'Open', 40.00);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 5001, 101, 'Initial phase started.');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE tasks ADD COLUMN created_by_user_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN customer_segment TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN sprint_identifier TEXT;
ALTER TABLE tasks ADD COLUMN original_estimate NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE departments ADD COLUMN functional_area TEXT;