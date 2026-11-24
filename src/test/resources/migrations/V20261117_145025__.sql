DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_limit NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO departments (name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget_allocation) VALUES ('Finance', 100000.00);

INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_lead', 'lead@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('mkt_spec', 'spec@corp.com', 2);

INSERT INTO projects (project_name, owner_id, start_date, budget_limit) 
VALUES ('Cloud Migration', 1, '2024-01-01', 150000.00);
INSERT INTO projects (project_name, owner_id, start_date, budget_limit) 
VALUES ('Brand Overhaul', 3, '2024-03-15', 75000.00);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Setup CI/CD Pipeline', 2, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Refactor Legacy Code', 2, 120);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 1, 'Ensure security scan integration is included');
INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (2, 2, 'Initial assessment completed');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Project Coordinator');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN points INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_planned_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN language_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE task_comments ADD COLUMN metadata_tags TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN ticket_system_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_completion_percent INTEGER;