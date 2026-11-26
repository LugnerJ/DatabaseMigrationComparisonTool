DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS service_app;
CREATE ROLE service_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT,
    version_label VARCHAR(50),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_assigned VARCHAR(50),
    joined_date DATE,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    complexity_score INTEGER,
    review_status VARCHAR(50),
    is_milestone BOOLEAN,
    dependencies_list TEXT
);
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users_profiles (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Initial Project', 'Migration Project', 10000.00, 'OPEN');
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Setup database', 100, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Create users', 100, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Define tables', 100, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Grant access', 100, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Load initial data', 50, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify constraints', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Optimize indexes', 0, 8);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Backup system', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Clean logs', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Write docs', 0, 10);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check dependencies', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Run tests', 0, 7);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Deploy', 0, 9);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Audit security', 0, 10);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Monitor resources', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check connectivity', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Validate inputs', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Manage sessions', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Scale cluster', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Review code', 0, 8);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Commit changes', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Build package', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Sync databases', 0, 7);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Patch OS', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Renew certificates', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Update drivers', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Configure firewall', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Set load balancer', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Prepare disaster recovery', 0, 9);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Refactor modules', 0, 8);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Add cache layer', 0, 7);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Optimize queries', 0, 9);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Analyze traffic', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Improve UI', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Fix bugs', 0, 10);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Add telemetry', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Upgrade framework', 0, 10);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Cleanup workspace', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Send notifications', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Handle requests', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Format codebase', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Implement auth', 0, 8);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Test scalability', 0, 9);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Create schema', 100, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Setup permissions', 100, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Define indexes', 100, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Set defaults', 100, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Insert metadata', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Cleanup tables', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify integrity', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Setup cron jobs', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Configure storage', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Run migration scripts', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Cleanup temporary files', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Perform vacuum analyze', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check disk usage', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check locks', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify constraints setup', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Final check', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Submit logs', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Archive data', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Set logging level', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Review configuration', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Finalize sprint', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Release milestone', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Update versioning', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Tag release', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Close issue tracker', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Inform stakeholders', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Update dashboard', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify status', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Cleanup environment', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Final documentation', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Post mortem report', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Collect metrics', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Analyze performance', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Provide feedback', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Review roadmap', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Update wiki', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Run cleanup script', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Refresh tokens', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify permissions', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Test connection', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Validate schema', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Compare snapshots', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check audit logs', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Monitor performance', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Adjust resources', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Scale instances', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Patch vulnerabilities', 0, 8);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Encrypt data', 0, 7);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Secure traffic', 0, 6);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Check headers', 0, 2);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Audit inputs', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Rate limit requests', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Block malicious traffic', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Backup databases', 0, 3);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Validate consistency', 0, 4);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Verify replication', 0, 5);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('Sync time', 0, 1);
INSERT INTO project_tasks (task_name, completion_percentage, complexity_score) VALUES ('End migration', 0, 1);