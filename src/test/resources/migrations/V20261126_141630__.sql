DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

GRANT manager_role TO developer_user;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Design', 'DES');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Management', 'MGT');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (proj_id, proj_name, budget, status, start_date) VALUES (501, 'Alpha', 50000.00, 'active', '2023-01-01');
INSERT INTO projects (proj_id, proj_name, budget, status, start_date) VALUES (502, 'Beta', 75000.00, 'planned', '2023-06-01');

INSERT INTO tasks (task_id, proj_id, assigned_to, title, priority, estimated_hours) VALUES (1001, 501, 101, 'Setup DB', 1, 20.0);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, priority, estimated_hours) VALUES (1002, 501, 102, 'API Integration', 2, 40.0);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, priority, estimated_hours) VALUES (1003, 502, 103, 'UX Research', 1, 30.0);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Database initialized.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1001, 101, 'Reviewing schema.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1002, 102, 'Starting API work.');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (1, 501, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (2, 501, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (3, 502, 103, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN status_update TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);