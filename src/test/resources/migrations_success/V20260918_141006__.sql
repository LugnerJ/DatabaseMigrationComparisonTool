DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_user;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_metadata TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assignment_type VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (dept_name, dept_code, budget, location) VALUES 
('Engineering', 'ENG', 500000.00, 'Building A'),
('Marketing', 'MKT', 250000.00, 'Building B'),
('Human Resources', 'HR', 100000.00, 'Building C'),
('Operations', 'OPS', 300000.00, 'Building D'),
('Finance', 'FIN', 450000.00, 'Building E'),
('Research', 'R&D', 700000.00, 'Building F');

INSERT INTO system_users (username, email, user_metadata) VALUES 
('alice', 'alice@company.com', 'admin'),
('bob', 'bob@company.com', 'developer'),
('charlie', 'charlie@company.com', 'manager'),
('david', 'david@company.com', 'analyst'),
('eve', 'eve@company.com', 'designer');

INSERT INTO projects (dept_id, title, start_date, status) VALUES 
(1, 'System Refactor', '2023-01-01', 'active'),
(2, 'Launch Campaign', '2023-02-01', 'planned'),
(6, 'Quantum Research', '2023-03-01', 'active');

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage) VALUES 
(1, 2, 'Refactor Database', 50),
(1, 2, 'Update Models', 20),
(2, 5, 'Logo Design', 90),
(3, 4, 'Data Analysis', 10);

INSERT INTO project_assignments (project_id, user_id, assignment_type, hours_allocated) VALUES 
(1, 1, 'lead', 100),
(1, 2, 'contributor', 200),
(2, 5, 'contributor', 50),
(3, 4, 'analyst', 150);

ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN approved_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);