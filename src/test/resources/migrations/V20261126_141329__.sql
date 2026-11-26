DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    changed_by VARCHAR(100),
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    severity_level INTEGER,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building A', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building D', 200000.00);

INSERT INTO users_profiles (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'Administrator');
INSERT INTO users_profiles (username, email, role) VALUES ('dev_one', 'dev1@corp.com', 'Developer');
INSERT INTO users_profiles (username, email, role) VALUES ('dev_two', 'dev2@corp.com', 'Developer');
INSERT INTO users_profiles (username, email, role) VALUES ('sales_lead', 'sales@corp.com', 'Manager');
INSERT INTO users_profiles (username, email, role) VALUES ('hr_rep', 'hr@corp.com', 'Staff');

INSERT INTO projects (project_name, start_date, manager_id, project_code) VALUES ('Migration Alpha', '2023-01-01', 1, 'PROJ-001');
INSERT INTO projects (project_name, start_date, manager_id, project_code) VALUES ('Client Portal', '2023-03-15', 2, 'PROJ-002');
INSERT INTO projects (project_name, start_date, manager_id, project_code) VALUES ('Internal Dashboard', '2023-06-01', 3, 'PROJ-003');

INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (1, 'Setup Database', 'Completed', 10);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (1, 'Write Migrations', 'In Progress', 40);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (2, 'Design UI', 'Pending', 20);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (2, 'API Integration', 'Pending', 30);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (3, 'Auth Logic', 'In Progress', 25);

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 2);

INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'projects', 1, 'admin_user');
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('UPDATE', 'tasks', 1, 'dev_one');
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'users', 5, 'admin_user');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Initial phase completed', 1);
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Minor bottleneck detected', 2);
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (2, 'Project started ahead of schedule', 1);

ALTER TABLE users_profiles ADD COLUMN status_code VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE users_profiles ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN assignment_priority INTEGER DEFAULT 1;
ALTER TABLE audit_trails ADD COLUMN transaction_id BIGINT;
ALTER TABLE project_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_assignments ADD COLUMN completed_by_user_id INTEGER;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN log_system_user VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN access_level INTEGER DEFAULT 1;