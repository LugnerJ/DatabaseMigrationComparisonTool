DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    value_text TEXT,
    last_updated TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO service_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO service_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO service_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE company_metadata TO service_admin;

GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE tasks TO report_viewer;
GRANT SELECT ON TABLE task_comments TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-15', 85000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Bob Jones', 'bob@company.com', '2021-03-22', 92000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (2, 'Charlie Brown', 'charlie@company.com', '2019-11-05', 70000, 'Active');

INSERT INTO projects (name, start_date, end_date, priority, is_active) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, TRUE);
INSERT INTO projects (name, start_date, end_date, priority, is_active) VALUES ('Legacy Cleanup', '2023-06-01', '2023-09-01', 2, TRUE);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Refactor DB', 'Change core logic', '2023-05-01', 40);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'CI/CD Setup', 'Automate builds', '2023-05-15', 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'This seems challenging');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Approved design');

INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('env', 'production', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE company_metadata ADD COLUMN internal_notes TEXT;

UPDATE employees SET personal_email = 'alice.personal@gmail.com' WHERE id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE tasks SET severity_level = 'High' WHERE id = 1;
UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE company_metadata SET internal_notes = 'Initial deployment meta' WHERE key_name = 'version';

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Engineer');

INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('maintenance_window', 'Sunday 02:00', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('backup_enabled', 'true', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('cache_ttl', '3600', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key_name, value_text, last_updated) VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

INSERT INTO audit_logs (event_name, actor_id) VALUES ('System Initialization', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('User Created', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('Table Migration', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('Data Seed', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('Permissions Update', 1);

GRANT SELECT, INSERT ON TABLE audit_logs TO service_admin;
GRANT SELECT ON TABLE audit_logs TO report_viewer;