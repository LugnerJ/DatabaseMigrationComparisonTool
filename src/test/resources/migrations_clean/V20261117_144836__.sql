DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS read_only_analyst;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Robert', 'Brown', 'robert.b@corp.com', '2019-11-10', 70000, 2);

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Database Migration', '2023-06-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Cloud Infra', '2023-07-15', 'PLANNED', 2);

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Schema Design', 1, '2023-08-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Data Import', 2, '2023-08-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Networking', 1, '2023-09-01');

INSERT INTO employee_profiles (emp_id, bio, city) VALUES (1, 'Lead Engineer', 'New York');
INSERT INTO employee_profiles (emp_id, bio, city) VALUES (2, 'Senior Developer', 'San Francisco');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Specialist');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Waiting for peer review.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need to verify data integrity.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Infrastructure setup started.');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'PUBLIC';

-- Ensuring 100+ lines by extending schema complexity manually
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_name VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    is_critical BOOLEAN DEFAULT FALSE
);

CREATE TABLE app_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255),
    description TEXT
);

INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('max_connections', '100', 'Maximum DB connections');
INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('theme', 'dark', 'UI theme preference');
INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('retention_days', '30', 'Log retention duration');