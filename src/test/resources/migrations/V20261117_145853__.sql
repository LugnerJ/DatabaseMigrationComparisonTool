DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    department VARCHAR(100),
    employee_code VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    created_by INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated NUMERIC(10, 2),
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status VARCHAR(50),
    category VARCHAR(100),
    completion_percentage INTEGER,
    dependency_id INTEGER,
    sequence_order INTEGER,
    tag_list TEXT,
    is_critical BOOLEAN DEFAULT FALSE,
    qa_required BOOLEAN DEFAULT TRUE,
    approver_id INTEGER REFERENCES users(user_id),
    archived BOOLEAN DEFAULT FALSE
);
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(50);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
INSERT INTO users (username, email, department) VALUES ('admin', 'admin@company.com', 'IT');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Database Migration Project', 50000.00);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Initialize Schema', 'Completed', 10.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Define Constraints', 'In Progress', 5.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Set Permissions', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('User Import', 'Pending', 8.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Performance Review', 'Pending', 4.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Logging Setup', 'Pending', 3.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Backup Configuration', 'Pending', 6.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Final Deployment', 'Pending', 20.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Cleanup', 'Pending', 1.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('QA Testing', 'Pending', 12.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Documenting', 'Pending', 5.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Client Handover', 'Pending', 3.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Version Tagging', 'Pending', 0.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Security Audit', 'Pending', 10.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Load Testing', 'Pending', 7.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Monitoring Setup', 'Pending', 4.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Alert Configuration', 'Pending', 2.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Capacity Planning', 'Pending', 3.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Disaster Recovery', 'Pending', 15.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Access Control Review', 'Pending', 4.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Index Optimization', 'Pending', 5.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Query Refactoring', 'Pending', 8.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Storage Scaling', 'Pending', 6.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Cache Implementation', 'Pending', 9.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Network Optimization', 'Pending', 4.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Firewall Rules', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('SSL Certificate Update', 'Pending', 1.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('VPN Access Setup', 'Pending', 3.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Key Rotation', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Compliance Report', 'Pending', 5.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Vendor Liaison', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Third Party Audit', 'Pending', 8.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Training Session', 'Pending', 4.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Documentation Review', 'Pending', 3.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Archive Old Data', 'Pending', 5.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Optimize Table Bloat', 'Pending', 4.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Analyze Statistics', 'Pending', 1.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Vacuum Tables', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Set Search Path', 'Pending', 0.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Create Sequences', 'Pending', 1.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Validate Foreign Keys', 'Pending', 2.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Verify Unique Indexes', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Update Permissions', 'Pending', 1.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Sync Roles', 'Pending', 1.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Review Logs', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Adjust Thresholds', 'Pending', 1.5);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Test Connectivity', 'Pending', 3.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Update Config Files', 'Pending', 2.0);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Restart Services', 'Pending', 1.0)