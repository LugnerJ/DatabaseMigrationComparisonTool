DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    zip_code VARCHAR(20),
    date_of_birth DATE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_user_id INTEGER,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    task_order INTEGER,
    difficulty_score INTEGER,
    estimated_hours INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_user_id) REFERENCES users(id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO user_profiles (user_id, bio, city) VALUES (1, 'System Administrator', 'Central');
INSERT INTO projects (owner_id, project_name, status) VALUES (1, 'Main Infrastructure', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Initial Setup', 10);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Database Initialization', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Security Audit', 20);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Load Testing', 8);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Deployment', 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Documentation', 15);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Monitoring Setup', 6);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Logging Implementation', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Network Configuration', 7);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Cache Optimization', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'API Integration', 12);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'User Auth Setup', 9);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Dashboard Creation', 11);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Reporting Engine', 14);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Data Migration', 25);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Email Templates', 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Validation Rules', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Error Handling', 6);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Unit Tests', 10);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Integration Tests', 12);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Performance Tuning', 8);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Deployment Scripting', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Configuration Management', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'SSL Setup', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Firewall Rules', 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Access Control', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Audit Trails', 4);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Compliance Check', 8);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Legacy Cleanup', 12);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Final Handover', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Post-launch Support', 40);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Feedback Analysis', 6);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Feature Request Refinement', 5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Version Release', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Cleanup', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Review', 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Closing', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Archiving', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Finalize Logs', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Report Generation', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Close Tickets', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Final Cleanup', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Project Sign-off', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Shutdown Services', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Release Notes', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Thank You Mail', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Final Cleanup Phase 2', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Verification', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Post-mortem', 4);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20) DEFAULT '1.0.0';
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN difficulty_score SET DEFAULT 1;