DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_admin;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_auth(user_id),
    total_budget NUMERIC(15, 2),
    project_phase VARCHAR(50) DEFAULT 'planning',
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(8, 2),
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER dev_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO departments (dept_id, dept_name, budget_code) VALUES (1, 'Engineering', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, budget_code) VALUES (2, 'Product', 'PRD-001');
INSERT INTO users_auth (username, email, password_hash, dept_id) VALUES ('admin_user', 'admin@corp.com', 'hash_v1', 1);
INSERT INTO projects (project_name, start_date, manager_id, total_budget) VALUES ('Alpha migration', '2023-01-01', 1, 50000.00);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Initial Schema setup', 5, 40.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Security audit', 5, 20.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'User role mapping', 4, 10.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Integration test', 3, 30.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Performance tuning', 2, 50.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Documentation update', 1, 15.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Backup verification', 4, 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Client review prep', 3, 8.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Deployment script', 5, 12.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Rollback strategy', 5, 10.0);
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(8, 2) DEFAULT 0.0;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50) DEFAULT 'standard';
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN authentication_method VARCHAR(50) DEFAULT 'local';
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER DEFAULT 20;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_tier VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN stack_framework VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN display_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN task_category_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER DEFAULT 14;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total NUMERIC(10, 2) DEFAULT 0.0;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users_auth ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN issue_severity VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;