DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20)
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP WITH TIME ZONE;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO projects (owner_id, project_name, description) VALUES (1, 'Default Project', 'Initial system migration project');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Initial Setup', 'Complete database initialization', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'User Migration', 'Move legacy users to app_users', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Security Review', 'Conduct code audit', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Documentation', 'Write API docs', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Refactoring', 'Optimize database schema', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Testing', 'Run integration tests', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Backup', 'Configure S3 storage', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Monitoring', 'Enable Prometheus metrics', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'CI/CD', 'Deploy GitHub Actions', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Logging', 'Centralize ELK stack', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Scalability', 'Implement load balancing', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Database', 'Setup replication', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Network', 'Configure VPC', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'UI', 'Update theme', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'QA', 'Manual testing', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Security', 'Rotate certificates', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Optimization', 'Index missing columns', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Migration', 'Update project schema', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Maintenance', 'Clear cache', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Analytics', 'Review user behavior', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Training', 'Onboard new staff', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Infrastructure', 'Update node version', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Compliance', 'GDPR check', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Integration', 'Third party API', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Version Control', 'Clean feature branches', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Feedback', 'Client review', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Cleanup', 'Remove dead code', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Release', 'Version 1.0.0', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Validation', 'Schema checks', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Performance', 'Profile memory usage', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Storage', 'Archiving old data', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Security', 'Dependency updates', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'API', 'REST endpoint update', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'UI', 'Accessibility testing', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Build', 'Docker image reduction', 'LOW');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'DevOps', 'Update terraform scripts', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #101', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #102', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #103', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #104', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #105', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #106', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #107', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #108', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #109', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #110', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #111', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #112', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #113', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #114', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #115', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #116', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #117', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #118', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #119', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Bug Fix', 'Resolve issue #120', 'CRITICAL');
INSERT INTO project_tasks (project_id, task_name, details, severity) VALUES (1, 'Final Review', 'Release approval', 'HIGH');