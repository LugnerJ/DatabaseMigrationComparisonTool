DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget INTEGER DEFAULT 0,
    start_date DATE NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    task_priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_start DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location_code TEXT DEFAULT 'HQ';
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name TEXT DEFAULT 'INTERNAL';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deadline DATE DEFAULT CURRENT_DATE + INTERVAL '30 days';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sensitivity_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS weekly_hours INTEGER DEFAULT 40;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG'), ('Design', 'DSG'), ('Product', 'PRD');
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1), ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha', 10000, '2023-01-01', 1), ('Beta', 20000, '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Setup DB'), (1, 'API Design'), (2, 'Wireframes');
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO project_assignments (project_id, emp_id) VALUES (1, 1), (2, 2);
UPDATE employees SET base_salary = 80000 WHERE first_name = 'Alice';
UPDATE employees SET base_salary = 75000 WHERE first_name = 'Bob';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Alpha';
UPDATE project_tasks SET complexity_score = 8 WHERE task_title = 'API Design';
UPDATE task_comments SET sensitivity_level = 2 WHERE comment_body LIKE '%complete%';
UPDATE project_assignments SET weekly_hours = 20 WHERE is_lead = FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS budget_cap INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_role_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skills TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS roadmap_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS start_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS passport_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS tags TEXT[];