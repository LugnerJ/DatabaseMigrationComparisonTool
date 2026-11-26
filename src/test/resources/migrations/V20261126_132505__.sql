DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (2, 'HR', 'Building B', 100000.00, 'HR-002');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (3, 'Marketing', 'Building C', 250000.00, 'MKT-003');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS-004');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (5, 'IT Support', 'Building A', 150000.00, 'IT-005');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 85000.00, '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 1, 75000.00, '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 2, 60000.00, '555-0103');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@example.com', '2022-06-12', 3, 90000.00, '555-0104');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (105, 'Edward', 'Norton', 'ed@example.com', '2023-02-10', 4, 70000.00, '555-0105');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id, progress_percentage) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 200000.00, 101, 25);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id, progress_percentage) VALUES (2, 'Website Redesign', '2024-02-01', '2024-08-01', 2, 50000.00, 102, 50);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, manager_id, progress_percentage) VALUES (3, 'HR Portal', '2024-03-01', '2024-09-01', 3, 75000.00, 103, 10);

INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to, due_date, complexity_score) VALUES (1001, 1, 'Analyze Infrastructure', 'Check existing cloud servers', 'In Progress', 101, '2024-03-01 17:00:00+00', 5);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to, due_date, complexity_score) VALUES (1002, 1, 'Draft Architecture', 'Design the cloud topology', 'Pending', 102, '2024-04-01 17:00:00+00', 8);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to, due_date, complexity_score) VALUES (1003, 2, 'Design Mockups', 'Create Figma files', 'In Progress', 104, '2024-03-15 17:00:00+00', 3);

INSERT INTO task_comments (comment_id, task_id, comment_body, author_id, is_flagged) VALUES (1, 1001, 'Need more resources.', 101, FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id, is_flagged) VALUES (2, 1001, 'Approved.', 102, FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id, is_flagged) VALUES (3, 1003, 'Too simple.', 105, TRUE);

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, metadata_info) VALUES ('INSERT', 'employees', 101, 'admin', 'Created Alice');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, metadata_info) VALUES ('INSERT', 'employees', 102, 'admin', 'Created Bob');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, metadata_info) VALUES ('UPDATE', 'projects', 1, 'manager_101', 'Updated progress');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 1, 101, 'Lead Architect', 160, '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (2, 1, 102, 'System Engineer', 120, '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (3, 2, 104, 'Designer', 80, '2024-02-01');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN is_active SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;