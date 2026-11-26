DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN job_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_since DATE;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, office_location, budget, sector) VALUES ('Engineering', 'Building A', 500000.00, 'Software');
INSERT INTO departments (name, office_location, budget, sector) VALUES ('Human Resources', 'Building B', 150000.00, 'Administration');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 3);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 70000, 2);
INSERT INTO projects (title, status, internal_code, client_name) VALUES ('Alpha Migration', 'Active', 'PROJ-001', 'Acme Corp');
INSERT INTO project_tasks (project_id, task_name, priority, is_billable) VALUES (1, 'Initial Schema Design', 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, priority, is_billable) VALUES (1, 'Database Indexing', 2, TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (1, 1, 'Starting design phase.', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_flagged) VALUES (1, 2, 'Design approved by lead.', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Junior Developer');