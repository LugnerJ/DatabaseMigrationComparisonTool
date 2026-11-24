DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(10)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    category_id INTEGER REFERENCES project_categories(category_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    active_flag BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON project_categories TO project_manager_user;

GRANT SELECT ON users TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;

INSERT INTO users (username, email, role, department_code) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT');
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 5);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Infrastructure', 'Server and network maintenance', 4);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Research', 'Market and technical analysis', 3);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Marketing', 'Promotion and advertising', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Human Resources', 'Recruitment and training', 1);

INSERT INTO projects (title, budget, start_date, status, category_id) VALUES ('Global Cloud Migration', 500000.00, '2024-01-01', 'in-progress', 1);
INSERT INTO projects (title, budget, start_date, status, category_id) VALUES ('Data Security Audit', 150000.00, '2024-02-15', 'planned', 2);
INSERT INTO projects (title, budget, start_date, status, category_id) VALUES ('Future Tech Scouting', 75000.00, '2024-03-01', 'active', 3);

INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Initial Backup', 'Backup all database instances', 40);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Provision VPC', 'Setup virtual private cloud networking', 24);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (2, 'Access Control Review', 'Verify all user permissions', 16);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Backup initiated successfully');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Backup completed with no errors');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for network approval');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEF-000';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN designation VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN redacted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';