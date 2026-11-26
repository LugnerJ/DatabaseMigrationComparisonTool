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
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER DEFAULT 30000,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'PLANNED'
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'BLDG_A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Marketing', 'BLDG_B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 1, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', 2, 60000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 5, 101, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id, status) VALUES (2, 'Web Portal Update', '2023-06-01', '2024-06-01', 3, 102, 'PLANNED');
INSERT INTO tasks (task_id, project_id, task_title, description, assigned_to, due_date, complexity_score) VALUES (1, 1, 'Schema Design', 'Create core tables', 102, '2023-03-01 17:00:00', 8);
INSERT INTO tasks (task_id, project_id, task_title, description, assigned_to, due_date, complexity_score) VALUES (2, 1, 'User Roles', 'Define permissions', 101, '2023-04-01 17:00:00', 5);
INSERT INTO tasks (task_id, project_id, task_title, description, assigned_to, due_date, complexity_score) VALUES (3, 2, 'UI Mockups', 'Draw layout', 103, '2023-07-15 12:00:00', 4);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 101, 'Looks good so far.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1, 102, 'Working on indexes now.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Frontend Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(100);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET description = 'Updated description' WHERE task_id = 1;
DELETE FROM task_comments WHERE author_id = 103;
DELETE FROM project_assignments WHERE assignment_id = 3;
INSERT INTO departments (dept_id, dept_name) VALUES (3, 'HR');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Eve', 'Adams', 'eve.a@corp.com', 3);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE projects SET tags = 'infrastructure' WHERE project_id = 1;
UPDATE projects SET tags = 'ui,ux' WHERE project_id = 2;
DELETE FROM employees WHERE emp_id = 104;
DELETE FROM departments WHERE dept_id = 3;
INSERT INTO departments (dept_id, dept_name) VALUES (4, 'Sales');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Frank', 'Castle', 'frank.c@corp.com', 4);
UPDATE employees SET salary = 65000 WHERE emp_id = 105;
UPDATE projects SET status = 'DELAYED' WHERE project_id = 2;
INSERT INTO tasks (task_id, project_id, task_title, description, assigned_to) VALUES (4, 2, 'Marketing Strategy', 'Analyze market', 105);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 4, 105, 'Strategy defined.');
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
DELETE FROM task_comments WHERE comment_id = 3;
DELETE FROM tasks WHERE task_id = 4;
DELETE FROM employees WHERE emp_id = 105;
DELETE FROM departments WHERE dept_id = 4;
INSERT INTO departments (dept_id, dept_name) VALUES (5, 'Legal');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (106, 'Grace', 'Hopper', 'g.hopper@corp.com', 5);
UPDATE employees SET salary = 90000 WHERE emp_id = 106;
UPDATE projects SET priority_level = 4 WHERE project_id = 1;
UPDATE tasks SET complexity_score = 10 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 6 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 3;
DELETE FROM employees WHERE emp_id = 106;
DELETE FROM departments WHERE dept_id = 5;
INSERT INTO departments (dept_id, dept_name) VALUES (6, 'Operations');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (107, 'Hank', 'Pym', 'h.pym@corp.com', 6);
UPDATE employees SET salary = 70000 WHERE emp_id = 107;
UPDATE projects SET tags = 'maintenance' WHERE project_id = 1;
UPDATE projects SET tags = 'frontend' WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 50 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 3;
DELETE FROM employees WHERE emp_id = 107;
DELETE FROM departments WHERE dept_id = 6;
UPDATE employees SET active = FALSE WHERE emp_id = 103;
UPDATE projects SET status = 'ON_HOLD' WHERE project_id = 2;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 1;
INSERT INTO departments (dept_id, dept_name) VALUES (7, 'Security');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (108, 'Ian', 'Malcolm', 'i.m@corp.com', 7);
UPDATE employees SET salary = 95000 WHERE emp_id = 108;
UPDATE projects SET tags = 'security,fix' WHERE project_id = 1;
UPDATE projects SET tags = 'web,js' WHERE project_id = 2;
UPDATE tasks SET complexity_score = 9 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 7 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 3;
DELETE FROM employees WHERE emp_id = 108;
DELETE FROM departments WHERE dept_id = 7;