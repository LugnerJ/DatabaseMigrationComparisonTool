DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    member_id INTEGER REFERENCES users(id),
    allocation_percentage INTEGER DEFAULT 100,
    active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('alice_manager', 'alice@company.com', 1, 'Senior Project Manager');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob_dev', 'bob@company.com', 1, 'Full Stack Developer');
INSERT INTO projects (name, start_date, manager_id, status) VALUES ('System Overhaul', CURRENT_DATE, 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 2, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial migration script prepared');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN urgency_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE users ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN started_on DATE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN annual_tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date_actual DATE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN working_hours_logged NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN read_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;