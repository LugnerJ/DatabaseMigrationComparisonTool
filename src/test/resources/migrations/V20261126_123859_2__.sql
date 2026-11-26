DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    actor_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(50),
    log_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Alpha Project', 'Core architecture migration', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Initial Schema Design', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Security Audit', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Performance Testing', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Documentation', 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'User Interface Mockups', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'API Endpoint Setup', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Database Index Optimization', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Server Provisioning', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'CI/CD Pipeline', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Integration Tests', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Logging Implementation', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Auth Module Development', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Storage Configuration', 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Backup Strategy', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Monitoring Setup', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Network Security', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Client Reporting', 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Legacy Data Cleanup', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Deployment Scripting', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Quality Assurance', 1, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Onboarding', 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Project Kickoff', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Scope Definition', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Resource Allocation', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Budget Approval', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Risk Assessment', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Stakeholder Meeting', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Vendor Selection', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Hardware Procurement', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Software Licensing', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Workspace Setup', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Team Building', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Environment Sync', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Requirement Refinement', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Coding Standards', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Project Architecture', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Tooling Evaluation', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Proof of Concept', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Design Review', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Security Review', 1, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Performance Baseline', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Code Repository Setup', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Branching Strategy', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Error Handling Framework', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Logging Setup', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Module Dependency Map', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Data Dictionary', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Backup Logic', 2, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Cleanup Routine', 3, 'COMPLETED')