DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100) NOT NULL,
    value_data TEXT,
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    difficulty_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON task_comments TO service_app_user;
GRANT SELECT, INSERT ON project_assignments TO service_app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT-01');
INSERT INTO departments (name, code) VALUES ('HR', 'HR-01');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS-01');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG-01');
INSERT INTO users (username, email, dept_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, dept_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO projects (title, description, start_date, budget) VALUES ('Migration Project', 'Database migration to PG 16', '2023-01-01', 50000.00);
INSERT INTO project_metadata (project_id, key_name, value_data) VALUES (1, 'env', 'production');
INSERT INTO project_metadata (project_id, key_name, value_data) VALUES (1, 'version', '1.0.0');
INSERT INTO project_tasks (project_id, assigned_to, title, difficulty_score) VALUES (1, 1, 'Setup Schema', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, difficulty_score) VALUES (1, 1, 'Apply Migrations', 8);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Task started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for approval');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hours_estimated INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag INTEGER;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN external_contractor BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN weight_percent INTEGER;
ALTER TABLE project_milestones ADD COLUMN description_text TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN internal_use_only BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN encrypted_value_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN edited_by INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_milestones ADD COLUMN phase_order INTEGER;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE project_members ADD COLUMN working_days_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN signature_required BOOLEAN;
ALTER TABLE departments ADD COLUMN location_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;