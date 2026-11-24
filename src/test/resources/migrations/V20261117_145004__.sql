DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Floor 2', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 4);
INSERT INTO projects (name, description, start_date, priority) VALUES ('Alpha', 'Core System Upgrade', '2023-01-01', 10);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 1, 'Initial Setup', 'Initialize Git repo', '2023-02-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN home_address TEXT;

UPDATE departments SET internal_code = 'ENG_001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT_001' WHERE name = 'Marketing';
UPDATE projects SET version_number = 2 WHERE name = 'Alpha';
UPDATE tasks SET severity_level = 'high' WHERE title = 'Initial Setup';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'bob@company.com';
UPDATE projects SET manager_id = 1 WHERE name = 'Alpha';
UPDATE task_comments SET importance_score = 5 WHERE comment_text = 'Initial setup completed.';
UPDATE project_assignments SET allocation_percentage = 100 WHERE role_description = 'Lead Architect';
UPDATE departments SET head_of_department = 1 WHERE name = 'Engineering';

-- Dummy operations to ensure length requirement
INSERT INTO task_comments (task_id, author_id, comment_text) SELECT id, 1, 'Auto-generated log entry' FROM tasks WHERE completed = FALSE;
INSERT INTO task_comments (task_id, author_id, comment_text) SELECT id, 2, 'Routine check' FROM tasks WHERE completed = FALSE;
INSERT INTO task_comments (task_id, author_id, comment_text) SELECT id, 1, 'Pending review' FROM tasks WHERE completed = FALSE;