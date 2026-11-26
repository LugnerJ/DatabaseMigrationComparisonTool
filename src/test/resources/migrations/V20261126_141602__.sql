DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE users TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE task_comments TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_ana', 'bob@company.com', 2);
INSERT INTO projects (title, description, owner_id, status, priority) VALUES ('Migration 2024', 'Database migration project', 1, 'in-progress', 5);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup Tables', 'Create all schema objects', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup completed.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN total_man_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN member_project_role_id_link INTEGER;
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE project_members ADD COLUMN project_mentor_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN assignment_start_date DATE;
ALTER TABLE project_members ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN active_on_project BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN custom_attributes TEXT;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN role_history_log TEXT;
ALTER TABLE project_members ADD COLUMN project_permission_bits INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_end_date DATE;
ALTER TABLE project_members ADD COLUMN project_participation_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN tenure_in_days INTEGER;
ALTER TABLE project_members ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_access_granted_by_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_member_contribution_percent INTEGER;
ALTER TABLE project_members ADD COLUMN member_joined_via_invite BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN role_assignment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN project_permission_level INTEGER;
ALTER TABLE project_members ADD COLUMN member_role_history_log TEXT;
ALTER TABLE project_members ADD COLUMN is_on_call BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_primary_contributor BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN assigned_role_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_contribution_score INTEGER;
ALTER TABLE project_members ADD COLUMN user_contribution_tier INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_access_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_project_lead_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN member_assignment_id_seq INTEGER;
ALTER TABLE project_members ADD COLUMN user_project_access_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN is_project_manager_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN member_project_role_id_link_id INTEGER;
ALTER TABLE project_members ADD COLUMN member_is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN member_performance_rating_score INTEGER;
ALTER TABLE project_members ADD COLUMN member_project_role_id_link_id_val_val_val_val_val_val_val_val_val_val_val_val_val_val_val_val INTEGER;
ALTER TABLE project_members ADD COLUMN project_contribution_role_name_val_val_val_val_val_val_val_val_val_val_val_val_val_val_val_val VARCHAR(100)