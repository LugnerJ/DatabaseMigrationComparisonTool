DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    account_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (user_id, username, email, account_status) VALUES (1, 'admin_user', 'admin@corp.com', 'active');
INSERT INTO users (user_id, username, email, account_status) VALUES (2, 'dev_user', 'dev@corp.com', 'active');
INSERT INTO users (user_id, username, email, account_status) VALUES (3, 'tester_user', 'qa@corp.com', 'active');

INSERT INTO projects (project_id, owner_id, project_name, budget) VALUES (101, 1, 'Alpha Core', 50000.00);
INSERT INTO projects (project_id, owner_id, project_name, budget) VALUES (102, 1, 'Beta Module', 25000.00);

INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 101, 1, 'Manager');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (3, 102, 2, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (4, 102, 3, 'Tester');

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority) VALUES (1, 101, 2, 'Init Repo', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority) VALUES (2, 101, 2, 'Configure CI', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority) VALUES (3, 102, 3, 'Write Tests', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority) VALUES (4, 102, 3, 'Run Coverage', 3);

ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN external_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN shift_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN metadata_blob TEXT;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN storage_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE project_members ADD COLUMN access_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN gl_account_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN regional_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_members ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN cost_allocation_percent NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN auditor_id INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE project_members ADD COLUMN license_key VARCHAR(255);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_work_authorized BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN server_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN database_schema VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);