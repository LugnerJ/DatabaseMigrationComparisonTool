DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    joining_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    role_name VARCHAR(100)
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON team_members TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'HR', 150000.00, 'Building B');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 95000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 98000);
INSERT INTO projects (project_id, name, status, priority) VALUES (1, 'Alpha Migration', 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1, 1, 'Schema Design', 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (2, 1, 'User Management', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 2, 'Initial review complete.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 1, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 1, 2, 'Data Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE team_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE team_members ALTER COLUMN joining_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN visibility_status SET DEFAULT 'Public';
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (3, 'Finance', 200000.00, 'Building C', 'FIN-001');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, status) VALUES (3, 2, 'Bob', 'Brown', 'bob.brown@corp.com', 75000, 'Active');
INSERT INTO projects (project_id, name, status, priority, version_code) VALUES (2, 'Beta Refactor', 'Planning', 2, 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to, complexity_level) VALUES (3, 2, 'Documentation', 3, 3);
INSERT INTO team_members (member_id, employee_id, role_description, is_lead, availability_percentage) VALUES (1, 1, 'Team Manager', TRUE, 100);
INSERT INTO team_members (member_id, employee_id, role_description, is_lead, availability_percentage) VALUES (2, 2, 'Backend Developer', FALSE, 80);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, visibility_status) VALUES (2, 2, 1, 'Need more requirements.', 'Private');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assigned_date, role_name, is_active) VALUES (3, 2, 3, '2023-10-01', 'QA', TRUE);