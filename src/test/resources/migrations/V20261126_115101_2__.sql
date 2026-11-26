DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_1;
DROP ROLE IF EXISTS app_user_2;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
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
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;

GRANT manager_role TO app_user_1;
GRANT developer_role TO app_user_2;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 101);
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1001, 500, 'Setup Database', 'Configure PostgreSQL cluster', 1, '2023-02-01');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date) VALUES (1002, 500, 'Write Migrations', 'Draft initial schema migrations', 2, '2023-02-15');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Base tables created.', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 1002, 'Working on relationships.', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 500, 101, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 500, 102, 'Backend Developer');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

INSERT INTO departments (dept_id, dept_name, location, budget, description) VALUES (3, 'HR', 'Building C', 150000.00, 'Human Resources Department');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (103, 3, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 60000.00, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (501, 'Hiring Drive', '2023-06-01', '2023-12-01', 'Planning', 103, 3);
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date, assigned_to) VALUES (1003, 501, 'Draft Ads', 'Create job postings', 3, '2023-06-15', 103);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_private) VALUES (9003, 1003, 'Needs approval.', 103, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hourly_rate) VALUES (3, 501, 103, 'Hiring Manager', 50.00);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, location, budget, description, internal_code) VALUES (4, 'Legal', 'Building D', 300000.00, 'Legal Services', 'LEG-01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, phone_number, department_head_id) VALUES (104, 4, 'Diana', 'Prince', 'diana@company.com', '2019-10-10', 95000.00, '555-0202', NULL);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, client_name) VALUES (502, 'Compliance Audit', '2023-08-01', '2023-09-01', 'Active', 104, 1, 'External Regulator');
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date, assigned_to, tags) VALUES (1004, 502, 'Audit Files', 'Review documents', 1, '2023-08-10', 104, 'Security');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_private, urgency_level) VALUES (9004, 1004, 'High priority audit.', 104, TRUE, 5);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hourly_rate, access_level) VALUES (4, 502, 104, 'Compliance Officer', 75.00, 'Administrator');