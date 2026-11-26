DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;
GRANT SELECT, INSERT ON task_comments TO staff_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2019-05-20', 92000.00, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Bob', 'Johnson', 'bjohnson@example.com', '2021-03-10', 75000.00, 2, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Alice', 'Brown', 'abrown@example.com', '2022-07-01', 88000.00, 4, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Charlie', 'Davis', 'cdavis@example.com', '2023-02-14', 65000.00, 5, 'Active');

INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1, 100000.00);
INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated) VALUES ('Cloud Transition', '2024-02-01', '2024-06-01', 2, 50000.00);
INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated) VALUES ('Security Audit', '2024-03-01', '2024-04-01', 1, 25000.00);

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, status) VALUES (1, 'Schema Design', 'Create core tables', '2024-02-01', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, status) VALUES (1, 'Data Migration', 'Move data from old system', '2024-05-01', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, status) VALUES (2, 'Setup AWS', 'Configure VPC and EC2', '2024-03-15', 1, 'Pending');
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to, status) VALUES (3, 'Penetration Test', 'Run automated security scans', '2024-03-20', 4, 'Pending');

INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (1, 1, 'Schema design looks good', '2024-01-15 10:00:00');
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (1, 2, 'Agree, proceeding to implementation', '2024-01-16 09:00:00');

INSERT INTO project_members (project_id, employee_id, role_title, assigned_date) VALUES (1, 1, 'Lead Developer', '2024-01-01');
INSERT INTO project_members (project_id, employee_id, role_title, assigned_date) VALUES (1, 2, 'Database Admin', '2024-01-01');
INSERT INTO project_members (project_id, employee_id, role_title, assigned_date) VALUES (2, 1, 'Architect', '2024-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Proposed';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;