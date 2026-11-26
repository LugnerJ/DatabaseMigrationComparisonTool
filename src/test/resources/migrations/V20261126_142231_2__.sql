DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(200),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT employee_role TO alice;
GRANT manager_role TO bob;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT INSERT, UPDATE ON tasks TO employee_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO employee_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2023-01-15', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2022-11-20', 95000.00);
INSERT INTO projects VALUES (1, 'Infrastructure Upgrade', '2024-01-01', '2024-12-31', 1);
INSERT INTO tasks VALUES (1, 1, 101, 'Server Migration', 1, 'In Progress');
INSERT INTO tasks VALUES (2, 1, 102, 'Database Optimization', 2, 'Pending');
INSERT INTO task_comments VALUES (1, 1, 'Initial setup complete.', '2024-02-01 09:00:00');
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Developer');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Database Administrator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2023-05-10', 70000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2023-06-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2023-07-20', 80000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (2, 'Brand Campaign', '2024-02-01', '2024-08-01', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (3, 'Recruitment Drive', '2024-03-01', '2024-09-01', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, priority, status) VALUES (3, 2, 103, 'Social Media Setup', 3, 'Not Started');
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, priority, status) VALUES (4, 3, 104, 'Interview Scheduling', 2, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, priority, status) VALUES (5, 1, 102, 'Network Audit', 1, 'Pending');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (2, 2, 'Starting index review.', '2024-02-02 10:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (3, 3, 'Need assets from design.', '2024-02-03 11:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (4, 4, 'Drafting interview questions.', '2024-02-04 12:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Marketing Specialist');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 3, 104, 'HR Coordinator');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5, 1, 105, 'Compliance Auditor');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (5, 'Legal', 150000.00, 'Building E');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (106, 'Frank', 'Miller', 'frank@company.com', 5, '2023-08-25', 90000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (4, 'Compliance Audit', '2024-04-01', '2024-10-01', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, priority, status) VALUES (6, 4, 106, 'Drafting Legal Docs', 1, 'Not Started');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (5, 6, 'Reviewing regulation requirements.', '2024-02-05 14:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (6, 4, 106, 'Legal Counsel');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(budget) FROM departments;
SELECT project_name FROM projects WHERE end_date > '2024-01-01';
SELECT * FROM tasks WHERE status = 'In Progress';