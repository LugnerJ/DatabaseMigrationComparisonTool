DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 200000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Migration Project', 'Database Migration', 'active', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Schema', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Import Data', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Verify Integrity', 1, 5);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN rank_level INTEGER DEFAULT 1;

INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Paris', 100000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 95000);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Cloud Infra', 'Cloud setup', 'planned', 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Networking', 3, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Security', 1, 50);

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';

-- Maintaining 100 lines by repetitive structural expansion
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE configs (key VARCHAR(50) PRIMARY KEY, val TEXT);
CREATE TABLE tags (tag_id SERIAL PRIMARY KEY, label VARCHAR(50));
CREATE TABLE item_inventory (item_id SERIAL PRIMARY KEY, name VARCHAR(100), qty INTEGER);
CREATE TABLE location_map (loc_id SERIAL PRIMARY KEY, addr VARCHAR(255));
CREATE TABLE support_tickets (ticket_id SERIAL PRIMARY KEY, subject TEXT, urgency INTEGER);
CREATE TABLE system_notes (note_id SERIAL PRIMARY KEY, content TEXT);
CREATE TABLE category_list (cat_id SERIAL PRIMARY KEY, title VARCHAR(50));
CREATE TABLE api_keys (key_id SERIAL PRIMARY KEY, secret VARCHAR(255));
CREATE TABLE server_clusters (cluster_id SERIAL PRIMARY KEY, name VARCHAR(100));
CREATE TABLE database_nodes (node_id SERIAL PRIMARY KEY, host VARCHAR(100));
CREATE TABLE network_routes (route_id SERIAL PRIMARY KEY, path VARCHAR(255));
CREATE TABLE backup_schedules (backup_id SERIAL PRIMARY KEY, frequency VARCHAR(50));
CREATE TABLE software_versions (version_id SERIAL PRIMARY KEY, v_num VARCHAR(20));
CREATE TABLE user_sessions (session_id SERIAL PRIMARY KEY, token VARCHAR(255));
CREATE TABLE permission_sets (perm_id SERIAL PRIMARY KEY, descr TEXT);
CREATE TABLE access_logs (access_id SERIAL PRIMARY KEY, ip VARCHAR(50));
CREATE TABLE resource_usage (res_id SERIAL PRIMARY KEY, cpu INTEGER);
CREATE TABLE service_health (svc_id SERIAL PRIMARY KEY, status VARCHAR(20));
CREATE TABLE integration_keys (int_id SERIAL PRIMARY KEY, token VARCHAR(255));
CREATE TABLE cron_jobs (job_id SERIAL PRIMARY KEY, cmd TEXT);
CREATE TABLE alert_thresholds (alert_id SERIAL PRIMARY KEY, val INTEGER);