DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_worker;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    salary_grade INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id),
    priority_level INTEGER DEFAULT 1,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    complexity_score INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE
);
CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO service_worker;
GRANT SELECT ON users_profiles TO service_worker;
GRANT SELECT ON projects TO service_worker;
GRANT SELECT ON project_members TO service_worker;
GRANT SELECT ON project_tasks TO service_worker;
INSERT INTO departments (name, code, metadata_info) VALUES ('Engineering', 'ENG', 'Core development team');
INSERT INTO departments (name, code, metadata_info) VALUES ('Design', 'DSN', 'Creative and UI/UX');
INSERT INTO departments (name, code, metadata_info) VALUES ('Operations', 'OPS', 'Infrastructure management');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('admin_user', 'admin@corp.local', 1, 'Admin', 'Root');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('dev_one', 'dev1@corp.local', 1, 'Dev', 'One');
INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Platform Overhaul', 'Refactoring legacy code', 50000.00, 'active', 1);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'Senior Developer', FALSE);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Database Migration', 'Convert schema to new version', 40);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'API Documentation', 'Update Swagger definitions', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Security Patch', 'Fix SQL injection points', 24);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Load Testing', 'Execute siege tests', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Logging Implementation', 'Setup centralized logging', 16);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Caching Layer', 'Implement Redis layer', 32);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'CI/CD Setup', 'Pipeline optimization', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Unit Testing', 'Achieve 90% coverage', 60);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Deployment Docs', 'Write deployment guide', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Backup Strategy', 'Automate pg_dump scripts', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'User Auth', 'OAuth2 integration', 40);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'UI Refactor', 'Apply new design system', 80);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Report Generator', 'Automate monthly PDF reports', 25);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Internal Audit', 'Review system logs', 15);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Cloud Migration', 'Move assets to S3', 30);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Data Cleansing', 'Remove inactive accounts', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Latency Monitor', 'Implement Prometheus metrics', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Service Discovery', 'Consul integration', 18);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Secret Rotation', 'Vault integration', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, details, estimated_hours) VALUES (1, 2, 'Capacity Planning', 'Estimate server needs', 8);
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN availability_score INTEGER DEFAULT 100;
ALTER TABLE users_profiles ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;