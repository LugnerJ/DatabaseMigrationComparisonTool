DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    user_role VARCHAR(50) DEFAULT 'viewer',
    department_code VARCHAR(10),
    preferred_language VARCHAR(5),
    is_admin BOOLEAN DEFAULT FALSE,
    profile_summary TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    budget INTEGER,
    priority INTEGER DEFAULT 1,
    category VARCHAR(100),
    status_label VARCHAR(50),
    archive_date TIMESTAMP,
    internal_ref VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    join_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER DEFAULT 0,
    seniority_level INTEGER DEFAULT 1,
    permissions_mask INTEGER DEFAULT 0,
    assigned_by_user INTEGER,
    department_unit VARCHAR(10),
    engagement_type VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    progress_percentage INTEGER DEFAULT 0,
    task_status VARCHAR(50),
    complexity_score INTEGER DEFAULT 0,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    tags VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewer_id INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@internal.com', 1000);
INSERT INTO projects (title, owner_id, budget) VALUES ('System Migration', 1, 50000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Schema Validation', 5);
INSERT INTO users (username, email, account_balance) VALUES ('dev_user', 'dev@internal.com', 500);
INSERT INTO projects (title, owner_id, budget) VALUES ('Database Refactor', 2, 25000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Table Creation', 8);
INSERT INTO users (username, email, account_balance) VALUES ('guest_user', 'guest@internal.com', 0);
INSERT INTO projects (title, owner_id, budget) VALUES ('Documentation', 3, 1000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'Write Specs', 2);
INSERT INTO users (username, email, account_balance) VALUES ('analyst', 'analyst@internal.com', 2000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Data Analysis', 4, 15000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'Clean CSVs', 7);
INSERT INTO users (username, email, account_balance) VALUES ('qa_lead', 'qa@internal.com', 3000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Quality Assurance', 5, 20000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (5, 'Run Tests', 4);
INSERT INTO users (username, email, account_balance) VALUES ('hr_mgr', 'hr@internal.com', 4000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Staffing', 6, 12000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (6, 'Interviewing', 3);
INSERT INTO users (username, email, account_balance) VALUES ('sales_lead', 'sales@internal.com', 6000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Market Expansion', 7, 100000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (7, 'Client Pitch', 9);
INSERT INTO users (username, email, account_balance) VALUES ('ceo', 'ceo@internal.com', 50000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Annual Strategy', 8, 200000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (8, 'Budget Planning', 10);
INSERT INTO users (username, email, account_balance) VALUES ('cfo', 'cfo@internal.com', 45000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Fiscal Audit', 9, 75000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (9, 'Review Ledgers', 6);
INSERT INTO users (username, email, account_balance) VALUES ('cto', 'cto@internal.com', 48000);
INSERT INTO projects (title, owner_id, budget) VALUES ('Tech Roadmap', 10, 300000);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (10, 'Infrastructure Upgrade', 10);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_sync TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN contract_status VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50)