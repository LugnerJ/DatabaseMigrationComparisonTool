DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255)
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    completed_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE users_profiles TO developer_user;
GRANT SELECT, UPDATE ON TABLE project_tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;

INSERT INTO departments (name, code, manager_email) VALUES ('Engineering', 'ENG', 'head@corp.com');
INSERT INTO departments (name, code, manager_email) VALUES ('Design', 'DES', 'art@corp.com');
INSERT INTO departments (name, code, manager_email) VALUES ('Marketing', 'MKT', 'promo@corp.com');
INSERT INTO departments (name, code, manager_email) VALUES ('HR', 'HRM', 'people@corp.com');
INSERT INTO departments (name, code, manager_email) VALUES ('Sales', 'SLS', 'revenue@corp.com');

INSERT INTO users_profiles (department_id, username, email, first_name, last_name) VALUES (1, 'john_doe', 'john@corp.com', 'John', 'Doe');
INSERT INTO users_profiles (department_id, username, email, first_name, last_name) VALUES (1, 'jane_smith', 'jane@corp.com', 'Jane', 'Smith');
INSERT INTO users_profiles (department_id, username, email, first_name, last_name) VALUES (2, 'bob_art', 'bob@corp.com', 'Bob', 'Art');

INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Migration V1', 'Database migration project', 50000.00, 'active');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (2, 'UI Refresh', 'Frontend redesign', 25000.00, 'planned');

INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 2, 'Setup Tables', 'Define schema architecture', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Permissions', 'Grant roles to users', 10);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Schema looks good.');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

UPDATE users_profiles SET active_project_count = 1 WHERE username = 'john_doe';
UPDATE projects SET budget = 55000.00 WHERE title = 'Migration V1';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'Setup Tables';
UPDATE departments SET internal_notes = 'High Priority' WHERE code = 'ENG';
UPDATE task_comments SET is_deleted = TRUE WHERE id = 1;

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'open';
ALTER TABLE task_comments ALTER COLUMN is_deleted SET DEFAULT FALSE;

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Designer');

CREATE INDEX idx_user_dept ON users_profiles(department_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN severity_level INTEGER DEFAULT 1;

UPDATE departments SET office_location = 'Building A';
UPDATE projects SET repository_url = 'https://git.corp.com/repo';
UPDATE project_tasks SET severity_level = 2 WHERE status = 'in-progress';

ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN archived SET DEFAULT FALSE;

VACUUM ANALYZE departments;
VACUUM ANALYZE users_profiles;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments