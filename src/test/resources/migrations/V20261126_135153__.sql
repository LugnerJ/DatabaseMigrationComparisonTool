DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_office VARCHAR(100)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    salary_level INTEGER,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_tags (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    tag_name VARCHAR(50),
    category VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_tags TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_tags TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, code, location_office) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location_office) VALUES ('Product', 'PROD', 'Building B');
INSERT INTO departments (name, code, location_office) VALUES ('Sales', 'SALES', 'Building C');
INSERT INTO departments (name, code, location_office) VALUES ('Marketing', 'MKT', 'Building D');
INSERT INTO departments (name, code, location_office) VALUES ('Human Resources', 'HR', 'Building E');

INSERT INTO users (username, email, password_hash, department_id, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'hashed_val', 1, 'Super', 'Admin');
INSERT INTO users (username, email, password_hash, department_id, first_name, last_name) VALUES ('jdoe', 'jdoe@corp.com', 'hashed_val', 2, 'John', 'Doe');
INSERT INTO users (username, email, password_hash, department_id, first_name, last_name) VALUES ('asmith', 'asmith@corp.com', 'hashed_val', 3, 'Alice', 'Smith');

INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('Project X', 'Top secret initiative', 50000.00, 1, 'active');
INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('System Overhaul', 'Refactoring legacy code', 25000.00, 2, 'active');

INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Initial Setup', 'Initialize repository', 1, 'in_progress');
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Cloud Migration', 'Move data to cloud', 2, 'todo');
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (2, 'Database Cleanup', 'Remove old indexes', 3, 'todo');

INSERT INTO task_tags (task_id, tag_name, category) VALUES (1, 'infrastructure', 'tech');
INSERT INTO task_tags (task_id, tag_name, category) VALUES (2, 'cloud', 'migration');
INSERT INTO task_tags (task_id, tag_name, category) VALUES (3, 'sql', 'performance');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on the setup.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more permissions for the cloud platform.');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Database Admin');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE task_tags ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_tags ADD COLUMN is_system_tag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE task_tags ADD COLUMN color_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE task_tags ADD COLUMN usage_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN contract_expiry DATE;
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE users ADD COLUMN hire_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN focus_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN corporate_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER DEFAULT 100;
ALTER TABLE users ADD COLUMN timezone_offset INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN equipment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20) DEFAULT 'read';
ALTER TABLE users ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_work_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN linked_in_profile VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE task_comments ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN display_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN tags_snapshot TEXT;
ALTER TABLE departments ADD COLUMN setup_date DATE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN mentioned_users TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES users(id);