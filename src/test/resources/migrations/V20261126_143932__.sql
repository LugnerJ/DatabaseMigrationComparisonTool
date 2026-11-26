DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_read;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    owner_id INTEGER REFERENCES users_auth(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_auth(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    posted_by INTEGER REFERENCES users_auth(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_admin;
CREATE ROLE app_read;
GRANT SELECT, INSERT, UPDATE ON users_auth TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO app_admin;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;
GRANT SELECT ON users_auth TO app_read;
GRANT SELECT ON projects TO app_read;
GRANT SELECT ON project_milestones TO app_read;
GRANT SELECT ON tasks TO app_read;
GRANT SELECT ON task_comments TO app_read;
GRANT SELECT ON project_assignments TO app_read;
INSERT INTO users_auth (username) VALUES ('admin_user');
INSERT INTO projects (project_name, owner_id) VALUES ('Alpha Project', 1);
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Initial Setup');
INSERT INTO tasks (milestone_id, task_description) VALUES (1, 'Define core architecture');
INSERT INTO task_comments (task_id, comment_text, posted_by) VALUES (1, 'Starting now', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users_auth ADD COLUMN email VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_name VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN first_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN permissions_mask INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE users_auth ADD COLUMN organization_unit VARCHAR(200);
ALTER TABLE project_milestones ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN review_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN progress_notes TEXT;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(200);
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_milestones ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE users_auth ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN target_date DATE;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN social_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN delivery_lead VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN review_frequency VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN quality_metric VARCHAR(100);
ALTER TABLE tasks ADD COLUMN request_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN system_origin VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users_auth ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN kpi_target VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE users_auth ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN component_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_goal TEXT;
ALTER TABLE users_auth ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50)