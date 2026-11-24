DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
INSERT INTO users (username, email, department, phone_number, office_location) VALUES ('admin_user', 'admin@corp.com', 'IT', '555-0101', 'Floor 1');
INSERT INTO users (username, email, department, phone_number, office_location) VALUES ('dev_lead', 'dev@corp.com', 'Engineering', '555-0102', 'Floor 2');
INSERT INTO projects (project_name, description, budget, priority_level, is_confidential, client_name, owner_id) VALUES ('Alpha Project', 'High priority core system', 50000.00, 'High', TRUE, 'BigClient', 1);
INSERT INTO tasks (project_id, title, status, priority, estimated_hours, assigned_to) VALUES (1, 'Initial Database Schema', 'in-progress', 5, 20, 2);
INSERT INTO task_comments (task_id, author_id, content, is_internal) VALUES (1, 1, 'Initial setup looks good', TRUE);
INSERT INTO project_assignments (project_id, user_id, role, is_lead) VALUES (1, 2, 'Lead Developer', TRUE);
INSERT INTO users (username, email, department, phone_number, office_location) VALUES ('manager_bob', 'bob@corp.com', 'Management', '555-0999', 'Top Floor');
INSERT INTO projects (project_name, description, budget, priority_level, is_confidential, client_name, owner_id) VALUES ('Beta Project', 'Mobile App', 25000.00, 'Medium', FALSE, 'SmallClient', 3);
INSERT INTO tasks (project_id, title, status, priority, estimated_hours, assigned_to) VALUES (2, 'Design Mockups', 'todo', 3, 40, 2);
INSERT INTO task_comments (task_id, author_id, content, is_internal) VALUES (2, 3, 'Make sure to follow brand guidelines', FALSE);
INSERT INTO project_assignments (project_id, user_id, role, is_lead) VALUES (2, 2, 'UI Designer', FALSE);
INSERT INTO users (username, email, department, phone_number, office_location) VALUES ('hr_alice', 'alice@corp.com', 'HR', '555-0001', 'Floor 1');
INSERT INTO projects (project_name, description, budget, priority_level, is_confidential, client_name, owner_id) VALUES ('HR Portal', 'Internal tool', 10000.00, 'Low', FALSE, 'Internal', 4);
INSERT INTO tasks (project_id, title, status, priority, estimated_hours, assigned_to) VALUES (3, 'Payroll Module', 'todo', 2, 80, 2);
INSERT INTO task_comments (task_id, author_id, content, is_internal) VALUES (3, 4, 'Deadline is Q3', TRUE);
INSERT INTO project_assignments (project_id, user_id, role, is_lead) VALUES (3, 2, 'Backend Developer', FALSE)