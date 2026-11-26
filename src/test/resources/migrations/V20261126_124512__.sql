DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_role VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    severity_level VARCHAR(20),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(5);
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN profile_summary TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO organizations (org_id, org_name, industry, tax_identifier) VALUES (1, 'Alpha Corp', 'Tech', 'TAX1001');
INSERT INTO organizations (org_id, org_name, industry, tax_identifier) VALUES (2, 'Beta Systems', 'Finance', 'TAX1002');
INSERT INTO system_users (user_id, username, email, role_name) VALUES (101, 'admin_user', 'admin@example.com', 'admin');
INSERT INTO system_users (user_id, username, email, role_name) VALUES (102, 'dev_user', 'dev@example.com', 'developer');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (1, 1, 'Development', 500000.00);
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (2, 2, 'Accounting', 750000.00);
INSERT INTO projects (project_id, org_id, project_name, priority_level) VALUES (50, 1, 'Migration Project', 1);
INSERT INTO projects (project_id, org_id, project_name, priority_level) VALUES (51, 1, 'Cloud Initiative', 2);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1001, 50, 'Setup Database', 10);
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1002, 50, 'Configure Tables', 20);
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (1, 1001, 101);
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (2, 1002, 102);
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (50, 'Initial setup complete', 'INFO');
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (50, 'Deployment initiated', 'WARN');
INSERT INTO audit_trails (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_trails (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'admin_user');