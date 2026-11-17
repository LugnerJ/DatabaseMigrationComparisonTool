DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('pm1', 'pm1@corp.com', 'Jane Smith');

INSERT INTO projects (project_name, description, budget, status, created_by) VALUES ('Cloud Migration', 'Migrate on-prem servers', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, description, budget, status, created_by) VALUES ('Security Audit', 'Review firewall logs', 12000.00, 'PLANNED', 1);

INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Database schema design', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup CI/CD pipeline', 2, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Scan network ports', 1, 'OPEN');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'DEVELOPER');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'MANAGER');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'DEVELOPER');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the schema design phase.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Please ensure normalization.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Need access to Gitlab runner.');

INSERT INTO project_assignments (project_id, task_id, remarks) VALUES (1, 1, 'Assigned to dev1');
INSERT INTO project_assignments (project_id, task_id, remarks) VALUES (1, 2, 'Assigned to dev1');
INSERT INTO project_assignments (project_id, task_id, remarks) VALUES (2, 3, 'Pending approval');

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN priority_order INT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN clearance_level INT;
ALTER TABLE project_assignments ADD COLUMN delivery_phase VARCHAR(50);