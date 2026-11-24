DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    location_code VARCHAR(10)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT,
    last_name TEXT,
    role TEXT DEFAULT 'staff',
    hired_date DATE,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    office_phone TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    status TEXT DEFAULT 'pending',
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    project_code VARCHAR(20) UNIQUE,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN theme_preference TEXT DEFAULT 'light';
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE users ADD COLUMN linkedin_profile TEXT;
ALTER TABLE users ADD COLUMN github_username TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE projects ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN total_risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_token TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_from_home BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('admin', 'admin@corp.com', 1, 'Super', 'Admin', 'admin');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('jdoe', 'jdoe@corp.com', 1, 'John', 'Doe', 'manager');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('asmith', 'asmith@corp.com', 2, 'Alice', 'Smith', 'developer');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('bwayne', 'bwayne@corp.com', 3, 'Bruce', 'Wayne', 'manager');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('ckent', 'ckent@corp.com', 1, 'Clark', 'Kent', 'developer');
INSERT INTO projects (project_name, project_code, status, budget_allocated) VALUES ('Apollo', 'APO-01', 'active', 50000.00);
INSERT INTO projects (project_name, project_code, status, budget_allocated) VALUES ('Zeus', 'ZEU-01', 'active', 75000.00);
INSERT INTO projects (project_name, project_code, status, budget_allocated) VALUES ('Hermes', 'HER-01', 'pending', 20000.00);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Initial Setup', 'completed', 3);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Backend API', 'in-progress', 8);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (2, 'Design Phase', 'completed', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial setup looks great!');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 5, 'Need more time for database schema.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 5, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 4, 'Product Owner');