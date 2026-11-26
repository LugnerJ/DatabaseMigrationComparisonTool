DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 1),
    status VARCHAR(20) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Design', 'LA', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000.00);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, dept_id, budget_allocated, priority_level) VALUES (500, 'Migration Alpha', '2023-01-01', '2023-12-31', 101, 1, 100000.00, 1);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, description, due_date, estimated_hours, status) VALUES (1001, 500, 102, 'Setup DB', 'Initialize schema', '2023-02-01 10:00:00', 20.5, 'in_progress');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Ensure indexes are optimized.');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, internal_code) VALUES (3, 'HR', 'SF', 100000.00, 'HR01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number) VALUES (103, 3, 'Charlie', 'Brown', 'charlie@company.com', 70000.00, '555-0101');
INSERT INTO projects (proj_id, proj_name, start_date, manager_id, dept_id, budget_allocated, priority_level, is_active) VALUES (501, 'Internal Portal', '2023-06-01', 103, 3, 50000.00, 2, TRUE);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, description, due_date, estimated_hours, status, complexity_score) VALUES (1002, 501, 103, 'Draft Policy', 'Write handbook', '2023-09-01 17:00:00', 40.0, 'todo', 3);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_private) VALUES (2, 1002, 103, 'Review pending approval.', TRUE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, is_lead) VALUES (1, 500, 101, 'Project Manager', TRUE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, is_lead) VALUES (2, 500, 102, 'Backend Developer', FALSE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, is_lead) VALUES (3, 501, 103, 'HR Coordinator', TRUE);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'onboarding';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'backlog';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT 'No comment';
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN proj_id SET NOT NULL;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, internal_code) VALUES (4, 'Sales', 'CHI', 300000.00, 'SL01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number, status) VALUES (104, 4, 'Diana', 'Prince', 'diana@company.com', 120000.00, '555-0202', 'active');
INSERT INTO projects (proj_id, proj_name, start_date, manager_id, dept_id, budget_allocated, priority_level, is_active) VALUES (502, 'Annual Sales Plan', '2023-11-01', 104, 4, 75000.00, 1, TRUE);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, description, due_date, estimated_hours, status, complexity_score) VALUES (1003, 502, 104, 'Define Targets', 'Q4 goals', '2023-12-01 09:00:00', 15.0, 'todo', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_private) VALUES (3, 1003, 104, 'Urgent.', FALSE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, is_lead) VALUES (4, 502, 104, 'Lead Sales Analyst', TRUE);