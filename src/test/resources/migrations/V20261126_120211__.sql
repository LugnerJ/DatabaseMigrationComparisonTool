DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    full_name VARCHAR(255),
    bio TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country_code VARCHAR(2),
    postal_code VARCHAR(20),
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    completion_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Initial Project', 10000.00, 'active');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'System Administrator', 'Initial Setup User');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Migrate Data', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Configure Security', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Training', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Implementation', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'QA Testing', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Review', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Launch Support', 11);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Review Metrics', 12);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Optimize Queries', 13);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Update Dependencies', 14);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Clean up Temporary Files', 15);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Renew Certificates', 16);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Logs', 17);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Update Documentation', 18);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Verify Backup Integrity', 19);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Scale Infrastructure', 20);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitor Error Rates', 21);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Analyze User Feedback', 22);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Plan Future Features', 23);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sync External Systems', 24);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Fix Known Bugs', 25);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Enhance UI', 26);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactor Legacy Code', 27);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Upgrade Framework', 28);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Implement Feature Flags', 29);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Configure CI/CD Pipeline', 30);