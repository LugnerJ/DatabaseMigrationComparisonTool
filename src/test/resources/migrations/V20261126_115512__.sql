DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    user_metadata TEXT
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(255),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    country VARCHAR(50),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority INT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_level INT,
    task_category VARCHAR(50),
    internal_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permission_level INT,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, user_metadata) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, description, status, budget) VALUES (1, 'Legacy Migration', 'Migrate all data to new schema', 'active', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root access account');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Database Design', 'Initial schema creation', 1, 40);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Architect', TRUE);
INSERT INTO users (username, email, user_metadata) VALUES ('dev_user', 'dev@example.com', 'Developer');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'API Setup', 'Framework implementation', 2, 80);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 2, 'Engineer', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('test_user', 'test@example.com', 'Tester');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'QA Testing', 'Regression testing', 3, 20);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 3, 'QA', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('guest_user', 'guest@example.com', 'Observer');
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 4, 'Viewer', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('manager_user', 'manager@example.com', 'Manager');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Project Planning', 'Milestone definitions', 5, 10);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 5, 'Manager', TRUE);
INSERT INTO users (username, email, user_metadata) VALUES ('support_user', 'support@example.com', 'Support');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Support Ticket Handling', 'Customer queries', 6, 100);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 6, 'Support', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('analyst_user', 'analyst@example.com', 'Analyst');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Data Analysis', 'Reporting', 7, 30);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 7, 'Analyst', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('designer_user', 'designer@example.com', 'Designer');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'UI Design', 'Mockups', 8, 50);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 8, 'Designer', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('writer_user', 'writer@example.com', 'Technical Writer');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Documentation', 'Manuals', 9, 40);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 9, 'Writer', FALSE);
INSERT INTO users (username, email, user_metadata) VALUES ('auditor_user', 'auditor@example.com', 'Internal Auditor');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, estimated_hours) VALUES (1, 'Security Audit', 'Review', 10, 20);
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 10, 'Auditor', FALSE);