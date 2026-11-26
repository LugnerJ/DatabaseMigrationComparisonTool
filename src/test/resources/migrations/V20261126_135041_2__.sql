DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_files;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_files (
    file_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_size_bytes BIGINT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_files TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_admin;
GRANT SELECT ON users TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON project_files TO app_readonly;
GRANT SELECT ON project_memberships TO app_readonly;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Core system migration', 50000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (1, 1, 'Setup Database', 10);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (1, 'schema.sql', '/storage/schema.sql', 2048);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'Owner');
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_files_project ON project_files(project_id);
CREATE INDEX idx_memberships_user ON project_memberships(user_id);
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (2, 'Beta Project', 'Frontend Refactor', 25000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (2, 2, 'Design System', 40);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (2, 'design.fig', '/storage/design.fig', 1048576);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (2, 2, 'Lead');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_files ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE project_memberships ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (3, 'Gamma Project', 'Marketing Campaign', 10000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (3, 3, 'Create Ads', 20);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (3, 'ad_copy.pdf', '/storage/ad_copy.pdf', 512000);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (3, 3, 'Member');
INSERT INTO users (username, email) VALUES ('analyst_user', 'analyst@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (4, 'Delta Project', 'Data Reporting', 15000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (4, 4, 'Generate Reports', 5);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (4, 'report.csv', '/storage/report.csv', 1024);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (4, 4, 'Analyst');
INSERT INTO users (username, email) VALUES ('audit_user', 'audit@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (5, 'Epsilon Project', 'Financial Audit', 5000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (5, 5, 'Review Logs', 15);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (5, 'audit.log', '/storage/audit.log', 20480);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (5, 5, 'Auditor');
INSERT INTO users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (6, 'Zeta Project', 'Human Resources', 30000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (6, 6, 'Team Review', 8);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (6, 'hr_policy.doc', '/storage/hr_policy.doc', 102400);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (6, 6, 'Manager');
INSERT INTO users (username, email) VALUES ('support_user', 'support@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (7, 'Eta Project', 'Ticket Desk', 20000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (7, 7, 'Resolve Tickets', 100);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (7, 'faq.txt', '/storage/faq.txt', 4096);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (7, 7, 'Support');
INSERT INTO users (username, email) VALUES ('ops_user', 'ops@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (8, 'Theta Project', 'Infrastructure', 60000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (8, 8, 'Server Patching', 12);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (8, 'infra.yaml', '/storage/infra.yaml', 8192);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (8, 8, 'Ops');
INSERT INTO users (username, email) VALUES ('legal_user', 'legal@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (9, 'Iota Project', 'Compliance', 12000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (9, 9, 'Contract Review', 20);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (9, 'contract.pdf', '/storage/contract.pdf', 1024000);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (9, 9, 'Legal');
INSERT INTO users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (10, 'Kappa Project', 'Testing', 18000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_hours) VALUES (10, 10, 'Unit Tests', 30);
INSERT INTO project_files (project_id, file_name, file_path, file_size_bytes) VALUES (10, 'tests.zip', '/storage/tests.zip', 5242880);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (10, 10, 'QA');