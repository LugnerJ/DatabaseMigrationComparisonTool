DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES app_users(user_id),
    project_id INT REFERENCES system_projects(project_id),
    role_assigned VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES app_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES app_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES app_users(user_id),
    hours_logged INT,
    work_date DATE
);
GRANT SELECT, INSERT, UPDATE ON app_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON system_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON app_users TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO system_projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'active');
INSERT INTO system_projects (project_name, budget, status) VALUES ('Beta', 75000.50, 'active');
INSERT INTO user_projects (user_id, project_id, role_assigned) SELECT user_id, project_id, 'Lead' FROM app_users, system_projects WHERE username = 'admin_user' AND project_name = 'Alpha';
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize base schema', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Write Tests', 'Cover all edge cases', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Design UI', 'Figma mockup', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Task in progress');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 3, 'Reviewing changes');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (1, 2, 8, '2023-10-01');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (1, 3, 4, '2023-10-01');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (2, 2, 6, '2023-10-02');
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(2048);
ALTER TABLE system_projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN department_id INT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20);
INSERT INTO app_users (username, email) VALUES ('temp_user_1', 't1@corp.com');
INSERT INTO app_users (username, email) VALUES ('temp_user_2', 't2@corp.com');
INSERT INTO app_users (username, email) VALUES ('temp_user_3', 't3@corp.com');
INSERT INTO system_projects (project_name, budget, status) VALUES ('Gamma', 10000.00, 'pending');
INSERT INTO system_projects (project_name, budget, status) VALUES ('Delta', 20000.00, 'pending');
INSERT INTO system_projects (project_name, budget, status) VALUES ('Epsilon', 30000.00, 'pending');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Initial Research', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Wireframing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Feedback Loop', 3);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Started research');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 5, 'Wireframes are ready');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (4, 4, 2, '2023-10-05');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (5, 5, 3, '2023-10-06');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (6, 6, 5, '2023-10-07');
ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_projects ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE app_users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO app_users (username, email) VALUES ('final_user', 'final@corp.com');
INSERT INTO system_projects (project_name, budget) VALUES ('Omega', 99999.99);
INSERT INTO project_tasks (project_id, title, priority) VALUES (6, 'Final Review', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (7, 7, 'Final review start');
INSERT INTO project_assignments (task_id, user_id, hours_logged, work_date) VALUES (7, 7, 1, '2023-10-08');