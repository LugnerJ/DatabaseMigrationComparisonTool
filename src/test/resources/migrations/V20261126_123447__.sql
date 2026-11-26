DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    lead_id INTEGER REFERENCES users_profiles(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    phase VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20),
    deadline DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core development team');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Campaign and outreach team');
INSERT INTO departments (name, code, description) VALUES ('Human Resources', 'HR', 'Staffing and operations');

INSERT INTO users_profiles (username, email, dept_id, salary, bio) VALUES ('admin_user', 'admin@corp.com', 1, 95000, 'System Administrator');
INSERT INTO users_profiles (username, email, dept_id, salary, bio) VALUES ('dev_one', 'dev1@corp.com', 1, 85000, 'Frontend developer');
INSERT INTO users_profiles (username, email, dept_id, salary, bio) VALUES ('dev_two', 'dev2@corp.com', 1, 82000, 'Backend developer');

INSERT INTO projects (title, lead_id, budget, phase) VALUES ('Cloud Migration', 1, 50000.00, 'Planning');
INSERT INTO projects (title, lead_id, budget, phase) VALUES ('Mobile App Refresh', 2, 25000.00, 'Execution');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, status) VALUES (1, 2, 'Setup VPC', 1, 40, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, status) VALUES (1, 3, 'DB Config', 1, 30, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, status) VALUES (2, 2, 'UI Components', 2, 80, 'Not Started');

INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by) VALUES ('projects', 1, 'CREATE', 'admin_user');
INSERT INTO audit_logs (entity_name, entity_id, action_type, performed_by) VALUES ('projects', 2, 'CREATE', 'admin_user');

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_status ON projects(is_completed);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp);

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(12,2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;