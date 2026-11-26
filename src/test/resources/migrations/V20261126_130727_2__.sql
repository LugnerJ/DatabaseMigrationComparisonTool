DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator');
INSERT INTO projects (title, description, status) VALUES ('Project Alpha', 'Initial system migration', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initialize Database', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure Security', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deploy API', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Verify Constraints', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Initial Data', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit Logs', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Unit Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Integration Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Acceptance Test', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Production Handover', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitoring Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Incident Response Plan', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Disaster Recovery Drill', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Capacity Planning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Optimization Review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code Review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Static Analysis', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dependency Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secret Rotation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Compliance Check', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Training', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access Control Review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Network Isolation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Scalability Assessment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Architecture Validation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Indexing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query Profiling', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Caching Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Logging Aggregation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error Tracking', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Analytics Integration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Third Party API Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Environment Configuration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secret Management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Certificate Rotation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Firewall Rules', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access Logging', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Retention Policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'GDPR Compliance', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cookie Policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Terms of Service', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Privacy Notice', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Internal Wiki Update', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Team Sync', 'pending');