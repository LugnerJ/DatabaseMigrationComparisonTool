DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO app_user_dev;
GRANT manager_role TO app_user_admin;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (title, description, budget_allocated) VALUES ('Database Migration', 'Migrate to PostgreSQL 16', 50000);
INSERT INTO projects (title, description, budget_allocated) VALUES ('New UI Design', 'Redesign the dashboard', 30000);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Schema design', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Data migration script', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'User flow analysis', 15);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Reviewing entity relationships');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Database Admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE tasks SET severity = 'high' WHERE estimated_hours > 30;

DELETE FROM project_assignments WHERE role_name = 'Intern';
DELETE FROM task_comments WHERE content = 'deprecated';

CREATE TABLE audit_log (id SERIAL PRIMARY KEY, event_desc TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE system_config (id SERIAL PRIMARY KEY, key VARCHAR(100), value VARCHAR(255));
CREATE TABLE access_keys (id SERIAL PRIMARY KEY, user_id INTEGER, key_value VARCHAR(255));
CREATE TABLE maintenance_schedule (id SERIAL PRIMARY KEY, task_name VARCHAR(255), scheduled_at TIMESTAMP);
CREATE TABLE internal_notes (id SERIAL PRIMARY KEY, note_text TEXT);

ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;