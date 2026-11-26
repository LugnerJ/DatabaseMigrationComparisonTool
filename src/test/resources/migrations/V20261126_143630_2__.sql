DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_memberships (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    joined_date DATE
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    hours_allocated NUMERIC(5, 2)
);
GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_memberships ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN progress_percentage INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'Design', 'Building B', 250000.00, 'DSN-002');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, TRUE, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-10', 70000.00, TRUE, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, status, department_id, client_name) VALUES (10, 'Cloud Migration', '2023-01-01', 'In Progress', 1, 'Global Corp');
INSERT INTO projects (project_id, project_name, start_date, status, department_id, client_name) VALUES (11, 'Brand Refresh', '2023-02-01', 'Planning', 2, 'Local Biz');
INSERT INTO tasks (task_id, project_id, task_description, priority, deadline, complexity_score) VALUES (1001, 10, 'Setup Database', 1, '2023-12-31 23:59:59', 5);
INSERT INTO tasks (task_id, project_id, task_description, priority, deadline, complexity_score) VALUES (1002, 10, 'Write API', 2, '2023-12-31 23:59:59', 8);
INSERT INTO project_memberships (membership_id, project_id, employee_id, role_name, joined_date, is_lead) VALUES (1, 10, 101, 'Architect', '2023-01-01', TRUE);
INSERT INTO project_memberships (membership_id, project_id, employee_id, role_name, joined_date, is_lead) VALUES (2, 11, 102, 'Lead Designer', '2023-02-01', TRUE);
INSERT INTO task_assignments (assignment_id, task_id, employee_id, hours_allocated, progress_percentage) VALUES (500, 1001, 101, 40.0, 100);
INSERT INTO task_assignments (assignment_id, task_id, employee_id, hours_allocated, progress_percentage) VALUES (501, 1002, 101, 80.0, 50);