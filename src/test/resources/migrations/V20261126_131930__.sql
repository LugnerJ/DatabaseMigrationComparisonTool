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
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    dept_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated INTEGER,
    lead_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_routing VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location, dept_code) VALUES ('Engineering', 500000, 'Building A', 'ENG');
INSERT INTO departments (name, budget, location, dept_code) VALUES ('Sales', 200000, 'Building B', 'SAL');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Lead Developer');
INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Migrate servers to AWS', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, title, status, severity_level) VALUES (1, 'Refactor Database', 'OPEN', 'HIGH');

UPDATE projects SET status = 'COMPLETED' WHERE id = 1;
UPDATE employees SET salary = 95000 WHERE email = 'john.doe@example.com';
UPDATE departments SET budget = 600000 WHERE name = 'Engineering';
UPDATE tasks SET actual_hours = 40 WHERE title = 'Refactor Database';
UPDATE task_comments SET comment_text = 'Initial progress report' WHERE id = 1;
UPDATE project_assignments SET role_description = 'Backend Architect' WHERE id = 1;

INSERT INTO project_assignments (project_id, employee_id, role_description) SELECT id, 1, 'Dev' FROM projects LIMIT 1;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started working on this task.');

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_log ADD COLUMN user_name VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN changes_summary TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;