DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences JSON
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT, UPDATE ON user_profiles TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT, INSERT ON project_members TO worker_user;
GRANT SELECT, UPDATE ON project_tasks TO worker_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('alice_mgr', 'alice@corp.com', 1, 'Senior Engineering Manager');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bob_dev', 'bob@corp.com', 1, 'Junior Developer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('charlie_sales', 'charlie@corp.com', 4, 'Sales Associate');

INSERT INTO projects (title, budget, status) VALUES ('Cloud Migration', 50000.00, 'In Progress');
INSERT INTO projects (title, budget, status) VALUES ('Office Renovation', 15000.50, 'Planning');
INSERT INTO projects (title, budget, status) VALUES ('Q4 Marketing Campaign', 25000.00, 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Migration', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Balancer Config', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Pick Paint Color', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Social Media Blast', 2, 8);

ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assigned_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.00;

UPDATE user_profiles SET internal_rank = 5 WHERE username = 'alice_mgr';
UPDATE user_profiles SET internal_rank = 1 WHERE username = 'bob_dev';
UPDATE projects SET status = 'Completed' WHERE id = 2;
UPDATE project_tasks SET completed = TRUE WHERE priority > 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_type, table_name, changed_by) VALUES ('INSERT', 'projects', 'system_admin');
INSERT INTO audit_log (event_type, table_name, changed_by) VALUES ('INSERT', 'tasks', 'system_admin');

CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50) UNIQUE
);

INSERT INTO tags (tag_name) VALUES ('urgent'), ('backlog'), ('feature'), ('bug'), ('infrastructure');

CREATE TABLE task_tags (
    task_id INTEGER REFERENCES project_tasks(id),
    tag_id INTEGER REFERENCES tags(id)
);

INSERT INTO task_tags (task_id, tag_id) VALUES (1, 5), (2, 1), (3, 5);

ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE user_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';