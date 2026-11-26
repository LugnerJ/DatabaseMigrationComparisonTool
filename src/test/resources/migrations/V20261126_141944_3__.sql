DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role_title TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    summary TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON tasks TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG-001', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT-002', 'Floor 2', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-05-15', 75000, 'Developer');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 1, 'active');
INSERT INTO tasks (project_id, summary, details, priority, assigned_to, deadline) VALUES (1, 'Setup Schema', 'Define tables and users', 1, 2, '2023-12-31 23:59:59');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good so far.');
INSERT INTO project_assignments (project_id, employee_id, assigned_role) VALUES (1, 2, 'Backend Developer');
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
UPDATE departments SET internal_notes = 'High priority department' WHERE code = 'ENG-001';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE projects SET priority_level = 'High' WHERE title = 'Database Migration';
INSERT INTO departments (name, code) VALUES ('HR', 'HR-003');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL-004');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN-005');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 60000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Dana', 'White', 'dana@company.com', 85000);
INSERT INTO projects (title, status) VALUES ('Marketing Campaign', 'planned');
INSERT INTO tasks (project_id, summary) VALUES (2, 'Design Banners');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Initial phase complete.');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Moving to phase two.');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Refactoring SQL.');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Documentation updated.');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Ready for deployment.');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 2);
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS-006');
INSERT INTO departments (name, code) VALUES ('Research', 'RES-007');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Adams', 'eve@company.com', 90000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Castle', 'frank@company.com', 70000);
INSERT INTO projects (title, status) VALUES ('Research Project', 'active');
INSERT INTO tasks (project_id, summary) VALUES (3, 'Gather Data');
INSERT INTO tasks (project_id, summary) VALUES (3, 'Analyze Results');
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 1);
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG-008');
INSERT INTO departments (name, code) VALUES ('Security', 'SEC-009');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Hopper', 'grace@company.com', 120000);
INSERT INTO projects (title, status) VALUES ('Security Audit', 'active');
INSERT INTO tasks (project_id, summary) VALUES (3, 'Report generation');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Data gathering started.');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Data gathering finished.');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Analysis in progress.');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Analysis completed.');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Finalizing report.');
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 2);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 1);
INSERT INTO departments (name, code) VALUES ('Product', 'PRD-010');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Pym', 'hank@company.com', 95000);
INSERT INTO projects (title, status) VALUES ('Product Launch', 'planned');
INSERT INTO tasks (project_id, summary) VALUES (1, 'Code Review');
INSERT INTO tasks (project_id, summary) VALUES (1, 'Security Review');
INSERT INTO task_comments (task_id, content) VALUES (3, 'Reviewing PR #1.');
INSERT INTO task_comments (task_id, content) VALUES (3, 'Approved.');
INSERT INTO task_comments (task_id, content) VALUES (4, 'Reviewing security.');
INSERT INTO task_comments (task_id, content) VALUES (4, 'No vulnerabilities found.');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 3);
INSERT INTO project_assignments (project_id, employee_id) VALUES (4, 3);
INSERT INTO projects (title, status) VALUES ('Maintenance', 'active');
INSERT INTO tasks (project_id, summary) VALUES (5, 'Update dependencies');
INSERT INTO tasks (project_id, summary) VALUES (5, 'Clean logs');
INSERT INTO task_comments (task_id, content) VALUES (5, 'Dependencies updated to latest.');
INSERT INTO task_comments (task_id, content) VALUES (6, 'Logs archived.');
INSERT INTO project_assignments (project_id, employee_id) VALUES (5, 3);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Pepper', 'ivy@company.com', 65000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Napier', 'jack@company.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ken', 'Adams', 'ken@company.com', 80000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Luis', 'Lane', 'luis@company.com', 82000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Mia', 'Wallace', 'mia@company.com', 88000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Nate', 'Fisher', 'nate@company.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Oscar', 'Isaac', 'oscar@company.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Paul', 'Atreides', 'paul@company.com', 150000)