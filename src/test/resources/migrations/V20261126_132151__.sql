DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_admin_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    headquarters_address VARCHAR(500),
    established_date DATE,
    employee_count INTEGER DEFAULT 0
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    org_id INTEGER REFERENCES organizations(id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_data TEXT,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    notes TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_table VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE app_user_role;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT ON audit_logs TO app_user_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Product Management', 'PM');

INSERT INTO organizations (name, tax_id, headquarters_address) VALUES ('Tech Corp', 'TC-9988', '123 Silicon Valley');
INSERT INTO organizations (name, tax_id, headquarters_address) VALUES ('Global Solutions', 'GS-1122', '456 Innovation Drive');

INSERT INTO users_profiles (username, email, full_name, department_id, org_id) VALUES ('john_doe', 'john@tech.com', 'John Doe', 1, 1);
INSERT INTO users_profiles (username, email, full_name, department_id, org_id) VALUES ('jane_smith', 'jane@tech.com', 'Jane Smith', 2, 1);

INSERT INTO projects (title, description, manager_id, budget, status_code) VALUES ('Migration Project', 'Database migration logic', 1, 50000.00, 'in-progress');
INSERT INTO projects (title, description, manager_id, budget, status_code) VALUES ('API Gateway', 'Building new microservices gateway', 1, 75000.00, 'planning');

INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, tags) VALUES (1, 'Schema Design', 1, 20, ARRAY['db', 'design']);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, tags) VALUES (1, 'Data Cleanup', 1, 15, ARRAY['data', 'cleanup']);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, estimated_hours, tags) VALUES (2, 'Auth Middleware', 2, 40, ARRAY['security', 'api']);

INSERT INTO audit_logs (entity_table, entity_id, action_type, performed_by, details) VALUES ('projects', 1, 'INSERT', 'system_admin', 'Initialized migration project');
INSERT INTO audit_logs (entity_table, entity_id, action_type, performed_by, details) VALUES ('users_profiles', 1, 'INSERT', 'system_admin', 'Added John Doe');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'normal';
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN active_region VARCHAR(100) DEFAULT 'Global';
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50) DEFAULT 'private';
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;