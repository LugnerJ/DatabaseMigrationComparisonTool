DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    managed_by INTEGER REFERENCES users_system(user_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_by VARCHAR(255)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    details VARCHAR(4000),
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    tags VARCHAR(500),
    priority_level VARCHAR(20),
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    joined_date DATE,
    allocation_percentage INTEGER DEFAULT 100,
    notes VARCHAR(1000),
    is_primary BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20) DEFAULT 'read'
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_system TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_admin;
GRANT SELECT ON TABLE users_system TO app_reporter;
GRANT SELECT ON TABLE projects TO app_reporter;
GRANT SELECT ON TABLE tasks TO app_reporter;
GRANT SELECT ON TABLE project_assignments TO app_reporter;
INSERT INTO users_system (username, email, account_status, is_admin) VALUES ('admin_user', 'admin@internal.com', 'active', TRUE);
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'System infrastructure upgrade', 50000.00, 'in-progress');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Setup Database', 'completed', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Security Audit', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Documentation', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Network Config', 'in-progress', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Server Provisioning', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Backup Strategy', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Load Testing', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Cache Implementation', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('CDN Setup', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Logging Integration', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Monitoring Setup', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('User Auth Migration', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('API Versioning', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Unit Testing', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('CI CD Pipeline', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Containerization', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('SSL Certificate Update', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Firewall Rules', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Log Rotation', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Data Cleaning', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Schema Validation', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Index Optimization', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Table Partitioning', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Vacuum Strategy', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Query Refactoring', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Stored Proc Clean', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('View Updates', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Sequence Reset', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Foreign Key Review', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Permission Audit', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Role Cleanup', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Audit Table Creation', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Trigger Implementation', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Encryption At Rest', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Data Masking', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Export Functionality', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Import Script', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Batch Job Design', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Scheduling Logic', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Dependency Tracking', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('UI Component Refactor', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('State Management', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Error Handling', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Notification System', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Localization Strings', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Dark Mode Support', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Accessibility Audit', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Browser Compatibility', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Mobile Responsiveness', 'pending', 'high');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Performance Profiling', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Code Review', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Deployment Strategy', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Rollback Plan', 'pending', 'critical');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Post Mortem', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Client Demo', 'pending', 'medium');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Stakeholder Briefing', 'pending', 'low');
INSERT INTO tasks (task_title, status, priority_level) VALUES ('Final Signoff', 'pending', 'critical');
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE