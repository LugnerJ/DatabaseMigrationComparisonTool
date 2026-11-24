DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS department_groups;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;
CREATE TABLE department_groups (
    group_id SERIAL PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL,
    hierarchy_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_metadata (
    metadata_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    key_name VARCHAR(100) NOT NULL,
    value_data TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER app_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO app_user_prod;
ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE department_groups ADD COLUMN parent_group_id INTEGER;
ALTER TABLE department_groups ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE department_groups ADD COLUMN head_user_id INTEGER;
INSERT INTO department_groups (group_name, hierarchy_level) VALUES ('Engineering', 1);
INSERT INTO department_groups (group_name, hierarchy_level) VALUES ('Marketing', 1);
INSERT INTO department_groups (group_name, hierarchy_level) VALUES ('Finance', 1);
INSERT INTO system_users (username, email, password_hash) VALUES ('admin_sys', 'admin@corp.internal', 'hash_01');
INSERT INTO system_users (username, email, password_hash) VALUES ('dev_one', 'dev1@corp.internal', 'hash_02');
INSERT INTO projects (project_code, title, start_date) VALUES ('P-001', 'Data Migration', '2023-01-01');
INSERT INTO projects (project_code, title, start_date) VALUES ('P-002', 'Cloud Transition', '2023-02-01');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Schema Design');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Query Optimization');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Infrastructure Setup');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Developer');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (1, 'environment', 'production');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (2, 'environment', 'staging');
INSERT INTO task_metadata (task_id, key_name, value_data) VALUES (3, 'environment', 'production');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on indexes.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Execution plans looks good.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
UPDATE projects SET status = 'active' WHERE project_code = 'P-001';
UPDATE projects SET status = 'active' WHERE project_code = 'P-002';
UPDATE system_users SET is_verified = TRUE WHERE username = 'admin_sys';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 3;
UPDATE user_profiles SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE user_profiles SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 1;
UPDATE department_groups SET cost_center = 'CC-100' WHERE group_name = 'Engineering';
UPDATE department_groups SET cost_center = 'CC-200' WHERE group_name = 'Marketing';
UPDATE department_groups SET cost_center = 'CC-300' WHERE group_name = 'Finance';
UPDATE system_users SET region_code = 'US-EAST' WHERE username = 'admin_sys';
UPDATE system_users SET region_code = 'EU-WEST' WHERE username = 'dev_one';
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;
UPDATE projects SET manager_id = 1 WHERE project_code = 'P-001';
UPDATE projects SET manager_id = 1 WHERE project_code = 'P-002';