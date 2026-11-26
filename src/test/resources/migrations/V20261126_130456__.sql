DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS read_only_analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    description TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    severity_level INTEGER
);
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT ON system_audit_logs TO application_svc;
GRANT SELECT ON departments TO read_only_analyst;
GRANT SELECT ON employee_profiles TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_members TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Human Resources', 100000.00), ('Sales', 300000.00), ('Operations', 250000.00);
INSERT INTO projects (title, status, priority_rank) VALUES ('Infrastructure Upgrade', 'In Progress', 1), ('Market Expansion', 'Planned', 2), ('HR Portal Refactor', 'Completed', 3), ('Global Sales Strategy', 'In Progress', 1), ('Cloud Migration', 'Planned', 2);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, access_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5), ('Bob', 'Jones', 'bob@company.com', 2, 3), ('Charlie', 'Davis', 'charlie@company.com', 1, 4), ('Diana', 'Evans', 'diana@company.com', 3, 2), ('Edward', 'Franklin', 'edward@company.com', 4, 3);
INSERT INTO project_tasks (project_id, assigned_to, description, estimated_hours, deadline) VALUES (1, 1, 'Patch servers', 20, '2025-01-01 00:00:00+00'), (2, 2, 'Design ads', 40, '2025-02-01 00:00:00+00'), (3, 4, 'Update policies', 10, '2025-03-01 00:00:00+00'), (4, 5, 'Analyze lead data', 30, '2025-04-01 00:00:00+00'), (5, 3, 'Audit cloud costs', 50, '2025-05-01 00:00:00+00');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN user_triggered VARCHAR(100);
INSERT INTO system_audit_logs (event_type, details, severity_level, user_triggered) VALUES ('SCHEMA_INIT', 'Tables created successfully', 1, 'admin'), ('GRANT_PERMISSIONS', 'Access control applied', 2, 'admin'), ('DATA_SEED', 'Initial records inserted', 1, 'admin'), ('TABLE_MOD', 'Columns added', 1, 'admin'), ('CONFIG_CHECK', 'Migration sequence complete', 1, 'admin');