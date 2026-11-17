DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    completed_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'in-progress', 2);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Security Audit', '2023-06-01', 'planned', 3);

INSERT INTO tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Redesign', 1, '2023-12-31', 40);
INSERT INTO tasks (project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 'API Documentation', 2, '2023-11-30', 20);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started working on the normalization process.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Drafting the OpenAPI spec.', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Systems Architect');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE tasks SET severity_level = 'high' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'medium' WHERE task_id = 2;
UPDATE projects SET manager_id = 2 WHERE project_id = 1;
UPDATE departments SET department_head_id = 2 WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE projects SET description = 'Migration of legacy servers to AWS' WHERE project_id = 1;
UPDATE tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_billable = FALSE WHERE assignment_id = 2;

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;

UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE employees SET birth_date = '1990-05-15' WHERE employee_id = 1;
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE tasks SET tags = 'refactor,sql' WHERE task_id = 1;
UPDATE task_comments SET reaction_code = 1 WHERE comment_id = 1;

ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN sprint_identifier TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);

UPDATE employees SET emergency_contact = 'Jane Doe (Wife)' WHERE employee_id = 1;
UPDATE tasks SET sprint_identifier = 'SPRINT-2023-A' WHERE task_id = 1;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE departments SET region = 'North America' WHERE department_id = 1;
UPDATE project_assignments SET hours_allocated = 40.00 WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN encryption_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

UPDATE employees SET passport_number = 'A1234567' WHERE employee_id = 1;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE projects SET encryption_required = TRUE WHERE project_id = 1;
UPDATE departments SET building_code = 'BLD-A' WHERE department_id = 1;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;