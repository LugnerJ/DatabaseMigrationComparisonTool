DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    department_id INTEGER REFERENCES departments(id),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON tasks TO team_lead;
GRANT SELECT, INSERT, UPDATE ON task_comments TO team_lead;
GRANT SELECT ON projects TO team_lead;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('pm_user', 'pm@corp.com', 'manager');
INSERT INTO users (username, email, role) VALUES ('lead_user', 'lead@corp.com', 'lead');
INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Web Redesign', 25000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Data Pipeline', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup VPC', 'done');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Deploy Kubernetes', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Design Mockups', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Frontend Implementation', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Analyze Requirements', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Select Architecture', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Proof of Concept', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Waiting for security review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Design files are ready.');
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (2, 1, 50);
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (3, 1, 100);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 3);
INSERT INTO project_members (project_id, user_id) VALUES (3, 1);
INSERT INTO project_members (project_id, user_id) VALUES (3, 2);
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);