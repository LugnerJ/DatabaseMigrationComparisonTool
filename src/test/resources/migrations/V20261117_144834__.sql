DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'draft',
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    severity INTEGER DEFAULT 1,
    category VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('user1', 'user1@example.com', 'Standard User');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud.', 50000.00);
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Database Optimization', 'Optimize SQL queries for performance.', 25000.00);
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 1, 'Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, estimated_effort) VALUES (1, 2, 'Setup VPC', 'Configure network interface.', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, estimated_effort) VALUES (1, 2, 'Setup RDS', 'Configure database instance.', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, estimated_effort) VALUES (2, 1, 'Query Analysis', 'Use EXPLAIN ANALYZE on slow queries.', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, estimated_effort) VALUES (2, 1, 'Index Creation', 'Add necessary indexes.', 8);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN blockers INTEGER[];
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
UPDATE users SET display_name = 'Administrator' WHERE username = 'admin';
UPDATE users SET display_name = 'John Doe' WHERE username = 'user1';
UPDATE projects SET progress_percentage = 10 WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Engineering' WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Database' WHERE title = 'Database Optimization';
UPDATE project_tasks SET environment = 'production' WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET environment = 'staging' WHERE task_name = 'Setup RDS';
UPDATE project_tasks SET resolution_notes = 'Pending infrastructure review.' WHERE task_name = 'Setup VPC';
INSERT INTO users (username, email, display_name) VALUES ('manager', 'manager@example.com', 'Project Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, task_name, severity) VALUES (2, 3, 'Weekly Report', 2);
UPDATE projects SET tags = ARRAY['urgent', 'migration'] WHERE title = 'Cloud Migration';
UPDATE projects SET tags = ARRAY['performance'] WHERE title = 'Database Optimization';
UPDATE project_tasks SET labels = ARRAY['infrastructure'] WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET labels = ARRAY['database', 'sql'] WHERE task_name = 'Setup RDS';
UPDATE project_tasks SET quality_score = 95 WHERE task_name = 'Query Analysis';
UPDATE project_tasks SET quality_score = 98 WHERE task_name = 'Index Creation'