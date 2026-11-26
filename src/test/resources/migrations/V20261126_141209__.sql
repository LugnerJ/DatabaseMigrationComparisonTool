DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department_id INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    user_metadata_notes TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    project_owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(100),
    archived_at TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    client_name VARCHAR(255)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    severity VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP,
    is_billable BOOLEAN DEFAULT TRUE,
    tags TEXT,
    milestone_name VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;
INSERT INTO users (username, email, full_name, department_id) VALUES ('admin', 'admin@sys.local', 'System Admin', 1);
INSERT INTO projects (project_name, budget, status, project_owner_id) VALUES ('Infrastructure Upgrade', 50000.00, 'active', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (1, 'Database Migration', 1, 'High', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (1, 'Server Config', 1, 'Medium', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (1, 'Network Setup', 1, 'High', 15);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (1, 'Backup Routine', 1, 'Critical', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (1, 'Access Control', 1, 'High', 8);
ALTER TABLE users ADD COLUMN social_security_token VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department_id) VALUES ('dev1', 'dev1@sys.local', 'Developer One', 2);
INSERT INTO users (username, email, full_name, department_id) VALUES ('dev2', 'dev2@sys.local', 'Developer Two', 2);
INSERT INTO users (username, email, full_name, department_id) VALUES ('dev3', 'dev3@sys.local', 'Developer Three', 2);
INSERT INTO users (username, email, full_name, department_id) VALUES ('qa1', 'qa1@sys.local', 'QA Lead', 3);
INSERT INTO users (username, email, full_name, department_id) VALUES ('support1', 'support1@sys.local', 'Support Desk', 4);
INSERT INTO projects (project_name, budget, status, project_owner_id) VALUES ('Web Revamp', 25000.00, 'planning', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (2, 'Design Mockups', 2, 'Low', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (2, 'Frontend Build', 3, 'High', 80);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (2, 'API Integration', 3, 'High', 60);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (2, 'User Testing', 5, 'Medium', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (2, 'Security Audit', 4, 'Critical', 30);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
INSERT INTO users (username, email, full_name, department_id) VALUES ('manager1', 'm1@sys.local', 'Senior Manager', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('analyst1', 'a1@sys.local', 'Data Analyst', 5);
INSERT INTO projects (project_name, budget, status, project_owner_id) VALUES ('Data Warehouse', 150000.00, 'in-progress', 6);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (3, 'Pipeline ETL', 7, 'High', 100);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (3, 'Dashboarding', 7, 'Medium', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (3, 'Data Cleaning', 7, 'High', 50);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (3, 'Storage Cluster', 1, 'Critical', 120);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (3, 'Access Logs', 1, 'Low', 10);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department_id) VALUES ('contractor1', 'c1@sys.local', 'External Staff', 6);
INSERT INTO users (username, email, full_name, department_id) VALUES ('contractor2', 'c2@sys.local', 'External Staff', 6);
INSERT INTO users (username, email, full_name, department_id) VALUES ('guest1', 'g1@sys.local', 'Guest User', 7);
INSERT INTO projects (project_name, budget, status, project_owner_id) VALUES ('Sandbox Project', 1000.00, 'open', 8);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (4, 'Environment Setup', 8, 'Low', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (4, 'Testing Tools', 8, 'Low', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (4, 'Clean Up', 9, 'Low', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (4, 'Documentation', 10, 'Medium', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, severity, estimated_hours) VALUES (4, 'Presentation', 10, 'Low', 4);
ALTER TABLE users ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN compliance_tier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
UPDATE users SET hourly_rate = 50.00 WHERE username = 'contractor1';
UPDATE users SET hourly_rate = 45.00 WHERE username = 'contractor2';
UPDATE users SET hourly_rate = 0.00 WHERE username = 'guest1';
UPDATE projects SET compliance_tier = 'ISO' WHERE project_name = 'Infrastructure Upgrade';
UPDATE projects SET compliance_tier = 'SOC2' WHERE project_name = 'Data Warehouse';
UPDATE projects SET compliance_tier = 'GDPR' WHERE project_name = 'Web Revamp';
UPDATE projects SET compliance_tier = 'NONE' WHERE project_name = 'Sandbox Project';