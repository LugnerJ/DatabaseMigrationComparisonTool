DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(id),
    is_priority BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('Finance', 200000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie_dev', 'charlie@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dave_hr', 'dave@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('eve_sales', 'eve@company.com', 3);

INSERT INTO projects (project_name, lead_user_id, is_priority) VALUES ('Database Migration', 1, TRUE);
INSERT INTO projects (project_name, lead_user_id, is_priority) VALUES ('Cloud Infrastructure', 1, TRUE);
INSERT INTO projects (project_name, lead_user_id, is_priority) VALUES ('HR Portal', 4, FALSE);
INSERT INTO projects (project_name, lead_user_id, is_priority) VALUES ('CRM Integration', 5, TRUE);
INSERT INTO projects (project_name, lead_user_id, is_priority) VALUES ('Q4 Marketing Campaign', 1, FALSE);

INSERT INTO project_tasks (project_id, title, assigned_user_id, status) VALUES (1, 'Schema Design', 2, 'in_progress');
INSERT INTO project_tasks (project_id, title, assigned_user_id, status) VALUES (1, 'Data Migration Script', 3, 'open');
INSERT INTO project_tasks (project_id, title, assigned_user_id, status) VALUES (2, 'AWS Setup', 2, 'open');
INSERT INTO project_tasks (project_id, title, assigned_user_id, status) VALUES (3, 'Employee Directory', 4, 'in_progress');
INSERT INTO project_tasks (project_id, title, assigned_user_id, status) VALUES (4, 'API Authentication', 3, 'open');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Ensure indices are normalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Will implement primary keys first.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Script is ready for testing.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Waiting for AWS credentials.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Need this finished by Friday.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Cloud Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 4, 'Product Owner');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 3, 'Integration Engineer');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN expiry_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN seniority_level VARCHAR(30);
ALTER TABLE projects ADD COLUMN objective VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN sprint_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE users ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE task_comments ADD COLUMN mentioned_users TEXT;
ALTER TABLE project_assignments ADD COLUMN timesheet_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN archivation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(10);
ALTER TABLE users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE users ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_printer_id VARCHAR(50);
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN total_hours_logged NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN hvac_zone_id VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE users ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rollback_plan_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_private_note BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating_index NUMERIC(3, 1);
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN incident_report_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN user_device_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;