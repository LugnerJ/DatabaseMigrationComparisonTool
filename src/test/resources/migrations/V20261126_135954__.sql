DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    category_id INTEGER REFERENCES project_categories(category_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    custom_attribute_key VARCHAR(50),
    custom_attribute_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(30),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    task_description TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 1);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Marketing', 'Advertising and outreach', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Design', 'UI and UX design', 3);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Research', 'Market analysis', 4);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Operations', 'Internal logistics', 5);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO users (username, email) VALUES ('tester_user', 'tester@example.com');
INSERT INTO users (username, email) VALUES ('support_user', 'support@example.com');

INSERT INTO projects (project_name, start_date, end_date, budget, status, category_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 50000.00, 'Ongoing', 1);
INSERT INTO projects (project_name, start_date, end_date, budget, status, category_id) VALUES ('Beta', '2023-02-01', '2023-06-30', 25000.00, 'Closed', 2);
INSERT INTO projects (project_name, start_date, end_date, budget, status, category_id) VALUES ('Gamma', '2023-03-01', '2024-03-01', 75000.00, 'Planning', 3);
INSERT INTO projects (project_name, start_date, end_date, budget, status, category_id) VALUES ('Delta', '2023-04-01', '2023-09-30', 10000.00, 'Ongoing', 4);
INSERT INTO projects (project_name, start_date, end_date, budget, status, category_id) VALUES ('Epsilon', '2023-05-01', '2023-11-30', 15000.00, 'Ongoing', 5);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, task_description) VALUES (1, 'Initial Setup', '2023-02-01', 2, 40, 'Setup server environment');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, task_description) VALUES (1, 'Database Design', '2023-03-01', 2, 80, 'Create schema objects');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, task_description) VALUES (2, 'Campaign Launch', '2023-06-01', 3, 20, 'Execute marketing blast');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, task_description) VALUES (3, 'Wireframe Mockups', '2023-04-01', 4, 100, 'Design UI prototypes');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, task_description) VALUES (5, 'Office Move', '2023-06-01', 5, 10, 'Relocate desk equipment');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'This looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on it.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Need more progress updates.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Final approval granted.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Inventory list updated.');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN bio TEXT DEFAULT 'N/A';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_categories ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN data_json VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN note VARCHAR(200);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN rating INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_metadata ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;