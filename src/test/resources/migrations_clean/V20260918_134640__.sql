DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assignee_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_tags (
    tag_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    tag_name VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    birth_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT, INSERT ON users, project_tasks, task_comments TO application_worker;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_worker;

INSERT INTO project_categories (name, description) VALUES ('Software Development', 'Projects related to coding and architecture');
INSERT INTO project_categories (name, description) VALUES ('Infrastructure', 'System administration and cloud services');
INSERT INTO project_categories (name, description) VALUES ('Marketing', 'Promotion and brand awareness');
INSERT INTO project_categories (name, description) VALUES ('Human Resources', 'Hiring and team management');
INSERT INTO project_categories (name, description) VALUES ('Research', 'Data analysis and future planning');
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.internal');
INSERT INTO users (username, email) VALUES ('jdoe', 'jdoe@corp.internal');
INSERT INTO users (username, email) VALUES ('asmith', 'asmith@corp.internal');
INSERT INTO users (username, email) VALUES ('bwayne', 'bwayne@corp.internal');
INSERT INTO users (username, email) VALUES ('ckent', 'ckent@corp.internal');
INSERT INTO projects (name, category_id, budget, status) VALUES ('Cloud Migration', 2, 50000.00, 'active');
INSERT INTO projects (name, category_id, budget, status) VALUES ('Web Redesign', 1, 25000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize AWS S3', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migrate SQL Server', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Frontend Wireframes', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting migration phase');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'DB connection strings updated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Initial design looks great');
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO user_profiles (user_id, bio) VALUES (2, 'Backend Developer');
INSERT INTO user_profiles (user_id, bio) VALUES (3, 'Frontend Engineer');
INSERT INTO project_assignments (user_id, task_id) VALUES (2, 1);
INSERT INTO project_assignments (user_id, task_id) VALUES (3, 3);
INSERT INTO task_tags (task_id, tag_name) VALUES (1, 'critical');
INSERT INTO task_tags (task_id, tag_name) VALUES (1, 'infrastructure');
INSERT INTO task_tags (task_id, tag_name) VALUES (2, 'database');
INSERT INTO task_tags (task_id, tag_name) VALUES (3, 'design');
INSERT INTO task_tags (task_id, tag_name) VALUES (3, 'web');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Reviewer');
INSERT INTO project_categories (name, description) VALUES ('Legacy', 'Deprecated systems');
INSERT INTO projects (name, category_id, budget, status) VALUES ('Archive System', 6, 1000.00, 'on-hold');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Data Export', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Tape Backup', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Ready to export');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Waiting for hardware');
INSERT INTO user_profiles (user_id, bio) VALUES (4, 'Project Consultant');
INSERT INTO user_profiles (user_id, bio) VALUES (5, 'Quality Assurance');
INSERT INTO project_assignments (user_id, task_id) VALUES (4, 4);
INSERT INTO project_assignments (user_id, task_id) VALUES (5, 5);
INSERT INTO task_tags (task_id, tag_name) VALUES (4, 'backup');
INSERT INTO task_tags (task_id, tag_name) VALUES (5, 'storage');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE project_categories ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE task_tags ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'assigned'