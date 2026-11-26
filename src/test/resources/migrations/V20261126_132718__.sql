DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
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
    assignee_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(status);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@internal.corp', 'System', 'Admin');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Initiative', 'Main system migration project', 50000.00);
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Database Schema Setup', 'Initialize core table structures');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Permissions Configuration', 'Apply roles and grant access');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Security Audit', 'Review access levels and user constraints');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Documentation', 'Draft technical migration guides');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Integration Test', 'Verify connections to application service');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Capacity Planning', 'Estimate storage growth for upcoming fiscal year');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Backup Strategy', 'Implement daily pg_dump procedures');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Data Sanitization', 'Purge legacy records older than 5 years');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Latency Optimization', 'Refactor query patterns for sub-100ms response');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Monitoring Setup', 'Configure system performance logging');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'CI/CD Pipeline', 'Integrate migration scripts with deployment process');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Load Balancing', 'Distribute query workload across read replicas');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Redundancy Check', 'Validate failover mechanisms for high availability');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Log Rotation', 'Update log management policies for system tables');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Archiving Policy', 'Automate historical data migration to cold storage');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Performance Baseline', 'Establish metrics for production environment');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Error Handling', 'Implement centralized logging for database exceptions');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Version Control', 'Tag current database state in migration repo');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Cleanup Routine', 'Remove temporary staging tables');
INSERT INTO project_tasks (project_id, assignee_id, task_name, task_description) VALUES (1, 1, 'Final Verification', 'Complete sign-off on database infrastructure');