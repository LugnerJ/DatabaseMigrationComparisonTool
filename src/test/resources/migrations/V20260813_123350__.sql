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
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000, '2022-02-20');
INSERT INTO projects (name, description, start_date, status) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01', 'active');
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Setup schemas', 1, '2023-02-01 10:00:00', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete', 1);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN phase TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE projects SET phase = 'Implementation' WHERE id = 1;
UPDATE employees SET certifications = 'AWS Certified' WHERE id = 1;
UPDATE tasks SET last_updated = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE task_comments SET importance_score = 5 WHERE id = 1;
UPDATE departments SET manager_name = 'John Doe' WHERE id = 1;
UPDATE projects SET tags = 'infrastructure' WHERE id = 1;

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Contributor');

ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE employees ADD COLUMN shift_hours TEXT;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;

UPDATE employees SET office_number = 101 WHERE id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE tasks SET completion_percentage = 10 WHERE id = 1;
UPDATE departments SET active_status = TRUE WHERE id = 1;
UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE employees SET shift_hours = '09:00-17:00' WHERE id = 1;
UPDATE tasks SET blocking_task_id = NULL WHERE id = 1;
UPDATE task_comments SET visibility_level = 'Public' WHERE id = 1;
UPDATE departments SET fiscal_year = 2024 WHERE id = 1;
UPDATE projects SET client_name = 'Internal' WHERE id = 1;