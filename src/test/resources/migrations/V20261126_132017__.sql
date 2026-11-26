DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INT DEFAULT 1,
    status TEXT DEFAULT 'pending',
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    hours_allocated INT,
    assignment_type TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 80000);
INSERT INTO projects (title, description, department_id) VALUES ('Cloud Migration', 'Move servers to cloud', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Q4 Campaign', 'Social media outreach', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Migration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Design Assets', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Launch Ads', 3);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting setup.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Reviewing schemas.');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 1, 80);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN importance_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_number TEXT;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_days INT;
ALTER TABLE project_members ADD COLUMN hours_per_week INT DEFAULT 40;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE employees SET office_location = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_location = 'Building B' WHERE department_id = 2;
UPDATE projects SET progress_percentage = 10;
UPDATE project_tasks SET estimated_days = 5;
UPDATE departments SET phone_number = '555-0101', office_floor = 1 WHERE id = 1;
UPDATE departments SET phone_number = '555-0202', office_floor = 2 WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    config_key TEXT UNIQUE,
    config_value TEXT
);

INSERT INTO system_config (config_key, config_value) VALUES ('max_employees', '500');
INSERT INTO system_config (config_key, config_value) VALUES ('tax_rate', '0.15');
INSERT INTO system_config (config_key, config_value) VALUES ('currency', 'USD');
INSERT INTO system_config (config_key, config_value) VALUES ('timezone', 'UTC');
INSERT INTO system_config (config_key, config_value) VALUES ('version', '1.0.0');

ALTER TABLE audit_log ADD COLUMN user_performed TEXT;
ALTER TABLE audit_log ADD COLUMN affected_row_id INT;
ALTER TABLE audit_log ADD COLUMN detail_text TEXT;

CREATE TABLE department_stats (
    id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(id),
    total_salary_expense NUMERIC(15, 2),
    headcount INT
);

INSERT INTO department_stats (dept_id, total_salary_expense, headcount) VALUES (1, 95000, 1);
INSERT INTO department_stats (dept_id, total_salary_expense, headcount) VALUES (2, 80000, 1)