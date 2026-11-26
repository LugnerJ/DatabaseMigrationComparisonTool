DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(200)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    role_level INTEGER DEFAULT 1,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50) DEFAULT 'UTC',
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    status_code VARCHAR(20),
    project_description TEXT,
    allocated_hours INTEGER,
    risk_assessment_score INTEGER,
    client_name VARCHAR(150),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_summary VARCHAR(500),
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    priority_weight INTEGER,
    is_blocking BOOLEAN DEFAULT FALSE,
    estimated_cost INTEGER,
    complexity_index FLOAT,
    iteration_number INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    access_granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT TRUE,
    visibility_level INTEGER
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    file_size_bytes BIGINT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    checksum_hash VARCHAR(64),
    mime_type VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON task_attachments TO developer_role;
ALTER TABLE users ADD COLUMN social_security_token VARCHAR(128);
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_review_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE task_attachments ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN backup_server_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_work_permitted BOOLEAN;
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_task_assignee ON tasks(assignee_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_attachment_task ON task_attachments(task_id);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_user_dept ON users(dept_id);
INSERT INTO departments (dept_name, dept_code, budget, office_location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (dept_name, dept_code, budget, office_location) VALUES ('Sales', 'SAL', 250000.00, 'Building B');
INSERT INTO users (username, email, first_name, last_name, dept_id, hire_date) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 1, '2023-01-01');
INSERT INTO users (username, email, first_name, last_name, dept_id, hire_date) VALUES ('asmith', 'asmith@corp.com', 'Alice', 'Smith', 1, '2023-02-15');
INSERT INTO projects (project_name, owner_id, status_code, client_name) VALUES ('Core System Upgrade', 1, 'IN_PROGRESS', 'Global Dynamics');
INSERT INTO tasks (project_id, assignee_id, task_summary, priority_weight) VALUES (1, 2, 'Initial Database Schema', 5);
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the schema migration process.');
INSERT INTO task_attachments (task_id, file_name, file_size_bytes) VALUES (1, 'architecture_diagram.pdf', 102455);